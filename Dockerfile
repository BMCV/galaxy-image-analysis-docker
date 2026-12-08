# Galaxy Image Analysis — Docker Image
# https://github.com/bgruening/docker-galaxy?tab=readme-ov-file#extending-the-docker-image--toc

FROM quay.io/bgruening/galaxy:26.1
LABEL org.opencontainers.image.authors="leonid.kostrykin@bioquant.uni-heidelberg.de"
ENV GALAXY_CONFIG_BRAND="Galaxy Image Analysis"

# Install required utilities
RUN apt update
RUN apt install -y xmlstarlet

# Enable GPU acceleration for Singularity containers
RUN xmlstarlet ed -L -s "/job_conf/destinations/destination[@id='slurm_cluster_singularity']" -t elem -n param -v "--nv" -i "/job_conf/destinations/destination[@id='slurm_cluster_singularity']/param[.='--nv']" -t attr -n id -v "singularity_run_extra_arguments" /etc/galaxy/job_conf.xml

# Hide categories
RUN xmlstarlet ed -L -d '/toolbox/section[@id="convert"]' /etc/galaxy/tool_conf.xml
RUN xmlstarlet ed -L -d '/toolbox/section[@id="fetchAlignSeq"]' /etc/galaxy/tool_conf.xml
RUN xmlstarlet ed -L -d '/toolbox/section[@id="bxops"]' /etc/galaxy/tool_conf.xml
RUN xmlstarlet ed -L -d '/toolbox/section[@id="hgv"]' /etc/galaxy/tool_conf.xml
RUN xmlstarlet ed -L -d '/toolbox/section[@id="plots"]' /etc/galaxy/tool_conf.xml
RUN sed -i 's|^\( *\)#\(\s*display_builtin_converters:\s*\).*|\1\2false|' /etc/galaxy/galaxy.yml

# Clean-up previously installed utilities
RUN apt purge -y xmlstarlet
RUN rm -rf /var/cache/apt/archives /var/lib/apt/lists/*

# Install GIA tools
WORKDIR /galaxy
ADD tools.yml "$GALAXY_ROOT_DIR/tools.yml"
RUN add-tool-shed --url 'http://testtoolshed.g2.bx.psu.edu/' --name 'Test Tool Shed'
RUN install-tools "$GALAXY_ROOT_DIR/tools.yml"

# Mark folders as imported from the host.
VOLUME ["/export/", "/data/", "/var/lib/docker"]

# Expose port 80 (webserver), 21 (FTP server)
EXPOSE :80
EXPOSE :21

# Autostart script that is invoked during container start
CMD ["/usr/bin/startup2"]
