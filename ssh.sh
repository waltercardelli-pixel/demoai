curl -fsSL https://tailscale.com/install.sh | sh
sudo sh -c 'nohup tailscaled --tun=userspace-networking >/tmp/ts.log 2>&1 &'
sleep 3
sudo tailscale up --ssh
whoami