# Robô Móvel em ROS 2 Jazzy: Desvio Cartesiano com LiDAR e Ponte Serial (`motor_bridge`)

Arquitetura em **ROS 2 Jazzy (`rclpy`)** de um robô móvel diferencial de baixo custo (sem encoders nas rodas), combinando leitura de LiDAR 2D (`/scan`), lógica de desvio reativo em coordenadas cartesianas (`obstacle_avoidance`) e ponte serial para controle dos motores via PWM (`motor_bridge`). Desenvolvido na pesquisa de Iniciação Científica (PIBIC/FAPEMA — Edital PRPGI nº 07/2025) no Núcleo de Robótica do IFMA Campus Imperatriz.

## Módulos do Projeto
- **`src/obstacle_avoidance_node.py`:** Converte varreduras polares do LiDAR em plano cartesiano `(x, y)` respeitando `RAIO_LATERAL` e `RAIO_FRONTAL`, executando máquina de estados (`ANDANDO`, `FREANDO`, `PAUSA_POS_FREIO`, `RECUANDO`, `PAUSA_PRE_GIRO`, `GIRANDO`, `PAUSA_POS_GIRO`) e publicando em `/cmd_vel`.
- **`src/motor_bridge.py`:** Assina `/cmd_vel` (`geometry_msgs/Twist`), calcula cinemática diferencial com saturação de PWM (`-max_pwm` a `+max_pwm`) e envia comandos `vel_esq,vel_dir\n` via porta serial (`pyserial`) para o microcontrolador dos motores, garantindo parada segura (`0,0\n`) ao encerrar o nó.
- **`scripts/ros2_commands.sh`:** Comandos de `colcon build`, `source` e inicialização do `sllidar_ros2`.

## Colaboração e Créditos
Projeto desenvolvido no Núcleo de Robótica do IFMA Campus Imperatriz em colaboração com o colega **Gustavo** ([@Porquin13](https://github.com/Porquin13)), que atuou principalmente na lógica de software de desvio de obstáculos, enquanto a construção física/mecânica (estrutura em PETG impressa na Creality K1 via Autodesk Fusion), eletrônica embarcada, integração da ponte serial e parte do código foram realizados por **Samuel Praga Sampaio** ([@Murioca](https://github.com/Murioca)).

- **Repositório colaborativo do colega:** [Porquin13/Robo-Movel-Autonomo-ROS2](https://github.com/Porquin13/Robo-Movel-Autonomo-ROS2)

## Estrutura
```text
ros2-lidar-obstacle-avoidance/
├── src/
│   ├── obstacle_avoidance_node.py
│   └── motor_bridge.py
├── scripts/
│   └── ros2_commands.sh
├── .gitignore
└── README.md
```

## Autor
**Samuel Praga Sampaio** — Graduando em Engenharia Elétrica e Bolsista PIBIC/FAPEMA (IFMA Campus Imperatriz)
