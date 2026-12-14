Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255229;
	b=gPOXjy+lfOWR3/jBIKfsUbb5zhopD+NHkOaj5gLijuUta8tVOkJXonU0jY3HmHm1f2gd
	 v2zaNi7WutnbiMKUyh0Yko8CdRKr+eHJhS4D0VXF5Qt9hL14+XKVm1Dte3HfiUiBUPO2p
	 Q9gthR+R3/IklrceD4yNBAWNd4A2TlTSzYMEJfXUdm7h3U5TxzL69F7tIcSR5/ZaEbYhJ
	 VEaXhTJvc+g1vXZmAcIeZ+36NHFsozEnHYK6BUR4RM2BnJ7Z3Kd6sevjAoAGNSaL9ZitC
	 uirbzGEyvHJf37gOIjPaHjLyeHY+AXvURNZJ8SE4kmI9Ryy4c38riN4WiLthimYRxDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bm1KFkGpR4ddK/iS2ihci8VRMzlEbiebgf2Kgdi2Qrs=;
	b=hJ4BerEaPOPv8DzO3sXq5dq3G6SE2F7mbKuw8hIpP0OF9nSqKuL0WeaLK681w32GNIGL
	 BCOfN2jsPHdaakNmF6Vn/4RSqYocBMywKtQ22ZAdoVDJa14/PqmZ1dJH6111kNm7Cntcn
	 VHKelAZjkrEdI58eauhME/EZPAMTzE+7WqjN4BRIqVB8EqlPA1huNTvw7/OWAAXQSvbbM
	 YGIDw1fLTOuPF7D+u3EHWjIbJE5rVgdzcJKdgbDeCyI2+kSul4gRzPlmbOfjkh9lKSF1o
	 PkvtCfITnF8EyeXarvBbV3A4PkBde0RAHbameuRMC5G8dD9UEVtf4sZlDcoSu+Tkxzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=lEQ6vEpI;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEE1606A327
	for <spacemit@lists.linux.dev>; Mon, 14 Dec 2026 13:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEE1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=lEQ6vEpI
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso2076304f8f.1
        for <spacemit@lists.linux.dev>; Mon, 14 Dec 2026 05:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797255226; x=1797860026; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bm1KFkGpR4ddK/iS2ihci8VRMzlEbiebgf2Kgdi2Qrs=;
        b=lEQ6vEpI1l17EQFd6xp+juDtnoBViqBceS87ECnTT9uqMHQIFWguEwIKie/lnvbBx3
         MzR+puusqL8iFcn5UU8/4QabqzuIHz7ryuHzrUnW/WkZ4/chBejkJ8R3ekpQA9jxUR2s
         lhutYf06UIUZ0Y9X1ijPpyFWxUn1wLdLJR91eyke4NKtWoDX5VcP/aIFL3a8uZzy5Ono
         f1xppi5L8DT68tVjHDHtIQT7MJTck4Omu4xV5C2sjw/5dCWu5SIv2+FqBjoyZ2zatk7J
         D3NZr4cVZIBHQl/07jC9r1GtUB/8ZscHNJH41fQGZcQpK4EHXCtS+lSeUD7rUhuqDb3L
         zoWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255226; x=1797860026;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bm1KFkGpR4ddK/iS2ihci8VRMzlEbiebgf2Kgdi2Qrs=;
        b=NPUM4ToLELkEeUC3wJGBxtriyI2CwmS/hG3TjBh8KaXSeSr9VYWE5ELGqaUh/eFba5
         p+Jb4IKe/iWRQ9N/QmQDV7ihnNCD8iJzlSCPTMc54cT8nSDdaJFzZ4hsYcB91eFSG+Mt
         70Wfvr5a32Tm/OWGa7VEez2/nzpQ3gUN4R7UR/K27/dKvonOIWOgGDOCdDuYh42APBb3
         aiXYVvKAReH+sapgDvRwzK7SS4Aqsk29KrpJY0tGbfbOwXlnL4ImwucxQT30WA5Np3s9
         J1ip4bNSZFQBvj9mGwRtC2RLYgtayF4wkPT2kvKnfovlGMjdxBAqN70kkvHtMFSa9Mru
         KySg==
X-Forwarded-Encrypted: i=1; AL+hErGxEt3TmDdpnm+wBAtYh1qm1FyirbT5jbSxJPdoLf6ojLhO14GcMvzBgAH0AhXGiJx9Yga2E+6I/g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGEA3pt9apw7kKR2Ku7/0mfdW+mBTT53NX3QgcWeShZQYRS4i9+
	1HT2HrS+XbeMSE0pUg2Lln0zph+qbKk3sz9BGoUdewAuAn3JIX94q6MoaXihkw9Bk+M=
X-Gm-Gg: AZFdTZdC4bSiUSgvvroMahRh4hXKqSjQWl9cElF+z21K+U3mgGx+A4dc+nSf+QGGtQu
	uDfo68J8booanCEEMsq0xJW1G4elSK4uVUyrdxc/ZHq0quLQq8SmhPnKea0EoUhLbqMPg76k79Q
	/6amHJ+Ebc+A6x5AQ7cqdNUXQysw0xtzrn2AjFIDyV4HNRPMhryPaX/b/IMV7AvYz679/REZQwP
	RkATgKGIrs0c86DpltLoEAd22EGckf2c56uqv5tlak7ok2mYT59QuoAaeJsdB6PI4CXXjelt/kR
	gHuKyTa7RshRlx4jV1Rhg3KIY4vt75ekl61Hoptsn/unF3jaY4NQ7KSiGX6xvOOaa+d7fMD7eXw
	jeUzq+ylKqRs0WrmYBLdniM9wBTIrXtNSA2iKBOGNow9zKzqLvo83OTA369KCwVvNFWbBc3YYgw
	IeExO2PlvOISPhI5G0HXTGpGtn1ydeDrHWLofAvZBAp258pYRP8NEJ35qRRrx0EIeKe+3AqTfgE
	GIpP87xBtBCufR77E76y+xZl52ulPjCPlY4WQZpVJ+gkCZyBUgvquUY0KE59SiHlSc99ewNyASE
	k/Qzvcl1RWtMaoBFzYSucdB3esoClCSk/Nv/LsYPqrYbEWt6VCajdT0358Qax0C7ltltZqpzxv+
	NS0kRwD151HOpCD0ThfFJrpb9nDrwBXG/ZRMFyNY+CmTWc8lU
X-Received: by 2002:a05:6000:26cf:b0:4e5:f447:426d with SMTP id ffacd0b85a97d-4e5f447426fmr8285586f8f.8.1797255226201;
        Mon, 14 Dec 2026 05:33:46 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9157sm10031419f8f.26.2026.12.14.05.33.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 05:33:45 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: [RFC PATCH v2] serial: 8250: enable auto flow control for XScale UARTs
Date: Mon, 14 Dec 2026 14:33:42 +0100
Message-ID: <20261214133342.69714-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The XScale-type UART (PXA, MMP, SpacemiT K1, all registered as
PORT_XSCALE) supports hardware RTS/CTS flow control through MCR[5]
(UART_MCR_AFE). The legacy PXA serial driver sets UART_MCR_AFE whenever
CRTSCTS is requested (serial_pxa_set_termios() in
drivers/tty/serial/pxa.c), but uart_config[PORT_XSCALE] in the 8250 core
lacks UART_CAP_AFE, so serial8250_set_afe() never sets it. With CRTSCTS
the hardware then never deasserts RTS when the 32-byte RX FIFO fills
up, the port relies on software throttling only, and interrupt latency
longer than the time needed to fill the remaining FIFO space (16 bytes
above the RX trigger level, ~1.4 ms at 115200 baud) results in RX
overruns.

On an Orange Pi RV2 (SpacemiT K1), UART2 is connected to a Broadcom
BCM4345 Bluetooth controller (hci_uart, 115200 baud, CRTSCTS). There
this showed up as an RX overrun (non-zero "oe" counter in
/proc/tty/driver/) during controller setup, followed by
"hci0: command 0x0c14 tx timeout" and a failed setup, which leaves
hci0 unusable for that boot. In a series of 36 boots, 10 failed this way,
each with an overrun. With UART_CAP_AFE added, MCR reads back with AFE
set and 36 of 36 boots completed setup with zero overruns. The kernel
configuration and the device tree blob were identical in both series;
apart from this change the two kernels differed only in an out-of-tree
watchdog driver (a panic notifier), which does not touch the UART.

Setting the "auto-flow-control" DT property instead is not equivalent:
8250_of then passes UART_CAP_AFE in up->capabilities, and
serial8250_set_defaults() only falls back to uart_config[type].flags
when the capabilities are zero, so the port would lose UART_CAP_FIFO,
UART_CAP_UUE and UART_CAP_RTOIE. This follows from reading the code; it
was not tested.

UART_CAP_AFE only takes effect through serial8250_set_afe(), that is
when CRTSCTS is set, so ports without hardware flow control (e.g.
consoles) are not affected.

autoconfig_16550a() builds up->capabilities for a detected XScale port,
and autoconfig() warns ("detected caps ... should be ...") when the
result differs from uart_config[], e.g. after TIOCSERCONFIG. Set
UART_CAP_AFE there as well, as is already done for PORT_16750 and
PORT_U6_16550A.

Testing: the series above ran on Linux 7.3.5 with Armbian's SpacemiT
patches and an out-of-tree Bluetooth device tree node (mainline
k1-orangepi-rv2.dts has no Bluetooth node). On this tree the change was
only build-tested (riscv defconfig, W=1, no new warnings). The
autoconfig_16550a() part was only build-tested: on the K1, 8250_of
fixes the port type, so autoconfig() only runs on TIOCSERCONFIG, which
I did not try. Not tested on PXA, MMP or CE4100 hardware.

The problem was investigated, and this patch and changelog were
prepared, with the help of an AI coding assistant (Claude, Anthropic):
it analysed the boot logs and the 8250 code and ran the boot series on
the submitter's board; the submitter reviewed the result.

Signed-off-by: Imre Váradi <varadi@v-m.hu>
---
Changes in v2:
- Also set UART_CAP_AFE in the XScale branch of autoconfig_16550a(), so
  that autoconfig() (e.g. via TIOCSERCONFIG) does not warn about a
  capability mismatch (reported by the Sashiko AI review of v1).
- No other changes; applies unchanged to current tty-next.

v1: https://lore.kernel.org/r/20261214095959.40902-1-varadi@v-m.hu

No Fixes: tag: I could not identify a single commit that introduced this;
the XScale entry has never had UART_CAP_AFE.

 drivers/tty/serial/8250/8250_port.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..d9d843083593 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -149,7 +149,8 @@ static const struct serial8250_config uart_config[] = {
 		.fifo_size	= 32,
 		.tx_loadsz	= 32,
 		.fcr		= UART_FCR_ENABLE_FIFO | UART_FCR_R_TRIG_10,
-		.flags		= UART_CAP_FIFO | UART_CAP_UUE | UART_CAP_RTOIE,
+		.flags		= UART_CAP_FIFO | UART_CAP_UUE | UART_CAP_RTOIE |
+				  UART_CAP_AFE,
 	},
 	[PORT_OCTEON] = {
 		.name		= "OCTEON",
@@ -1050,7 +1051,8 @@ static void autoconfig_16550a(struct uart_8250_port *up)
 			 * We'll leave the UART_IER_UUE bit set to 1 (enabled).
 			 */
 			up->port.type = PORT_XSCALE;
-			up->capabilities |= UART_CAP_UUE | UART_CAP_RTOIE;
+			up->capabilities |= UART_CAP_UUE | UART_CAP_RTOIE |
+					    UART_CAP_AFE;
 			return;
 		}
 	}

base-commit: 9fad79584d4dfea535eb3c43a83d2ed639a6537f
-- 
2.47.3

