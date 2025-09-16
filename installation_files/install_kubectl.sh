curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl.sha256"

echo -e  "\n================= VALIDATION KEY ====================\n"
echo "$(cat kubectl.sha256)  kubectl" | sha256sum --check
echo -e  "\n"

sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

sudo mv kubectl /usr/local/bin
rm -f kubectl 

echo -e "\nkubectl successfully downloaded...\n"
kubectl version --client --output=yaml
