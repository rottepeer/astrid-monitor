# ASTRID Monitor

A Docker Compose stack to receive and visualize Belgian ASTRID network messages using an RTL-SDR. It utilizes `rtl_fm` and `multimon-ng` for reception and decoding, **TimescaleDB** (PostgreSQL) for storage, and **Grafana** for visualization.

> **Security:** This project is intended for local development only. Database passwords and configurations are not hardened for production or public use.

## Prerequisites

* **Docker & Docker Compose:** [Install instructions](https://docs.docker.com/engine/install/)
* **RTL-SDR Hardware:** Plugged into the host machine.

## Quick Start

```bash
git clone https://github.com/rottepeer/astrid-monitor
cd astrid-monitor
sudo docker compose up -d --build
```


## Grafana Configuration

1. Open **http://localhost:3000** (login: `admin` / `admin`).
2. **Add Data Source:** Connections -> Data Sources -> Add PostgreSQL.
3. **Settings:**
* **Host:** `timescaledb:5432`
* **Database:** `postgres`
* **User:** `postgres`
* **Password:** `password`
* **TLS/SSL Mode:** `disable`
* **TimescaleDB:** `enabled` (at the bottom).


4. **Import Dashboard:** Dashboards -> New -> Import. Upload or paste the contents of `dashboard.json`.

## Troubleshooting

### USB Device Errors

You may encounter the following error when starting the stack

```
Kernel driver is active, or device is claimed by second instance of librtlsdr.
In the first case, please either detach or blacklist the kernel module
(dvb_usb_rtl28xxu), or enable automatic detaching at compile time.

usb_claim_interface error -6
Failed to open rtlsdr device #0.
```
If you do please do the following.
1. Blacklist the kernel modules on your host:

```bash
sudo tee /etc/modprobe.d/blacklist-rtlsdr.conf <<EOF
blacklist dvb_usb_rtl28xxu
blacklist rtl2832
blacklist rtl2830
EOF

```

2. Unplug the RTL-SDR
3. Run `sudo modprobe -r dvb_usb_rtl28xxu`
4. Plug it back in

Now it should work.

## Sources

* **[rtlsdr-docker](https://github.com/legacycode-docker/rtlsdr-docker)** – Good example of the Osmocom RTL-SDR software in a Docker environment and handling USB passthrough.
* **[dumphfdl-grafana-stack](https://github.com/alphafox02/dumphfdl-grafana-stack)** – Very similar project. Inspiration for the design of an SDR to Grafana pipeline.