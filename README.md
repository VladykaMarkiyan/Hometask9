Vladyka Markiyan 4CS-31

```

./run.sh                                                              запуск інстанса
ssh -i my-key.pem ubuntu@                                             увійти в інстанс
ssh -i my-key.pem -L 5566:127.0.0.1:2375 ubuntu@                      відкрити порт
scp -i my-key.pem -r ./nginx ubuntu@:/home/ubuntu/                    копіювання файлів
docker -H localhost:5566 build -t my-nginx .                          збірка docker через ssh
sudo docker build -t my-nginx .                                       збірка docker на інстансі
sudo docker run -d -p 80:80 my-nginx                                  запуск nginx

```