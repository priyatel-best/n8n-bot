FROM n8nio/n8n:latest 
USER root 
RUN mkdir -p /home/node/.n8n && chown -R node:node /home/node/.n8n 
USER node 
ENV N8N_PORT=10000 
ENV N8N_HOST=0.0.0.0 
ENV N8N_PROTOCOL=https 
ENV GENERIC_TIMEZONE="Europe/Moscow" 
CMD ["n8n", "start"]
