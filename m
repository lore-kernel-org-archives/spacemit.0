Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720937;
	b=azvGe9N1c53VDh2iK2f+bEL4nujVEeDV4Y2hB/E2iTHPAdj4xgSgyuEOeMnYTTb0F6Z2
	 JHDCkYOkuEy9d5yjd2hdCgmLgT9rI/DUnvSpTVfACYeCuf0iET3eyNZvBHZrD3Qk1hYxD
	 cSFIYOc3GsRQdRpWjTKmokYaY7Nlb9JZ5jgXtBooPG7Roppgl3bw2ug4TnMU3eFqPB3uM
	 jy4SDIjimRuf2fuRIwSfMNQ7J5kMLGEv1p+fKihjApmqBl7h8QNCgpP0Tbh7H+VIJ9kY4
	 T05CGVl4sjM43y6Q4rM4X+3wVUf5grpnZ3+BDPWUIJerzM++M93Ber+hbink6F7Lflw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
	b=Mv/j99M8RXQu2UT8q6VHl8Yxe89Jy1h7f6Ig0BTPAvQrJoeiRwMKVjN5mFCL2ssrDuE4
	 knW1IjwAEoVKbgvEIvthOvvDFQvBA5ky+XwGGg9x0aI3jLFou/gwxzmK1gmPl1CiJRmfY
	 jJDovg5p7ti6mcxL04sKt0Nq+yGJRIaacdxJsg5abv4DYyRPn13+IPNzUOJVyrY1G9qmi
	 mf9RoSlp9mwgRWPgjOWrJoZSYoIb2JicVhe3/hixxVxtbG4hIA4ZAo1IrDsuiFUYfMdRI
	 bv03qgzPzgRlwBUoxuHtZCQ2CtTm6VkbOflA6w+FubE4PB6OusM78Byf0ueUTHw46PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=Quo7a3+C;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B2F606A33C
	for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 22:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B2F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=Quo7a3+C
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so264205e9.0
        for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 14:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797720935; x=1798325735; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
        b=Quo7a3+CyhEcV1BjXJJELn7soP8Xj2dK2FkCoY0NHr85t/ko5FR6rded2N34IfxnsX
         GpPiPq0tmzTd8+1JhjnVYWzVq2VNx6/HLQMnKS7oxtMG++5pNG4U0jRTiUwAJqnd7AQ/
         X+itPOC8Aqk33EbFRpCIQ9QvMSyaUzeDQhMh9TKliDjf1z+saAXB00kiPkw641Xk9Qpm
         kaqBGT6MFkLcyziMaiM+JhAIAdrBytT2MD6w+El2ehM1k1qgzdo3CK1kMX8ttiu4iDbc
         VWHENPM2uNkTAYon8UN3nFtA4Q0uovlb3BvqqSVCxrdO/Ccfs3G3douSN+kU4v0s1NSw
         5UoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720935; x=1798325735;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
        b=sjqLGIudH/kI+ejjf0gR/3GnmkCMHhr5gcUsXHvgcw7zbw/bC5jBG+UyvK9axXavH5
         wuBDrj3Uj3mIAgxYP8AdlZIFeNVt2qVmNmJkPOFFxVAE3HJq2i4FQL/l47sfHSTCoVxV
         9zh5Zismy2PexkTLub2IgYHFtXbFCehJpumNKeEUhgLRI1k2Tdr0Zbdw2r+uTqIT+yce
         8vuGkAxx7s28RFPNokBJmGaDkpKss2A+sa6uCtdriFRs+6YYNkl6P/EqWCKRhMTj2wFE
         PKW794SE9E45MOb9k4zPzMxqipWV+1+Qtsp+2XEEBeG67wM3RdElN+8iGUh8Yfysn4b4
         If+Q==
X-Forwarded-Encrypted: i=1; AL+hErHK7oz+ZdYwN7OqdiEoGjNAIN3V4G7tONyKcR6CLghYBPnat7LaeA/diqZueAm1K8xG6JhUDm77pw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGHGqI0du1+uoxU6RrVCqvE43BMNj5T8YjjyEn5F3Goq0b4Gp/L
	MSpu9iEJto3baiK2xuKjTbcDIeyjAQlfKpLjB3C/qArfMpwuA/jBIGgmIvpb/UuFafU=
X-Gm-Gg: AZFdTZfyL3mDCuhsSxws853Ao7tt3Au7zF7HbtNG7Z7z7D/wA3mYq1tKypanQPUyDxo
	gvQGt0qMW3AePIrGYuQx9kRT0pu7a3MjsXH7DJPHHPKBjbPf5kUGsSWxKyY1IjS6JhCwd0mYfvk
	dw7hNNuSNEMkHxKvGYyv3C/bXPmdrW5UtpZHvikjz7P0MjEVH/rv+XVz3a7jTR9U3o5gtgNaCRi
	XSr3k/xApyIctraSRdQTlRcFNaR2JqbSlWIpw/1zfPv8WqgWAip67rDMtEaMcVUk+k98fxVl4bs
	KzY4tvppnZUmzveGgJjdxhPQQF6XPpeDj3d0rU7Fz+lSeE9YXfZm2pBIT7ev95FlTxz6dgGxE5B
	hY9TRkqQUwV+ZqcZ4JPkAIbJDH+/5MSkBBS3T1gBhYSyugOAg5SmodsLckiOKCePfo9PDYHQjAs
	NZaPRxpv6SOpUdHeahOFxa2SceSGhS2eydBkACDzkeMsabmdQSyaXIteZ7nHLyQlwd871Lxny+Q
	3GtqLfHUOH0rXQT3AKf9KYq/RxCPnV4Zx27IcTC+iy0LK2rZMVza/AkrcUig/oJU468idsGMJa2
	et2/zwdmo0+mXPmHenVykGFI0jm2fLzzfFRmLhiCt9GunNQQfa9R9ASlM4/xKGY5MivpJqSI6Yz
	BeH9QvB1V8iBcnTNaJUOxmwkDfEwsF1XJ1QQsiU/Eea37AyQ2
X-Received: by 2002:a05:600c:c16a:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdb6f77d0bmr27121715e9.26.1797720935146;
        Sat, 19 Dec 2026 14:55:35 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm97714425e9.3.2026.12.19.14.55.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:55:34 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Yegor Yefremov <yegorslists@googlemail.com>,
	Stefan Roese <sr@denx.de>,
	Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: [RFC PATCH v4 3/3] serial: 8250: enable auto flow control for XScale UARTs
Date: Sat, 19 Dec 2026 23:55:22 +0100
Message-ID: <20261219225522.14866-4-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219225522.14866-1-varadi@v-m.hu>
References: <20261219225522.14866-1-varadi@v-m.hu>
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
when CRTSCTS is set and, with the previous patch, neither RTS nor CTS is
a GPIO. Ports without hardware flow control (e.g. consoles) and ports
that use GPIOs for RTS/CTS are therefore not affected.

autoconfig_16550a() builds up->capabilities for a detected XScale port,
and autoconfig() warns ("detected caps ... should be ...") when the
result differs from uart_config[], e.g. after TIOCSERCONFIG. Set
UART_CAP_AFE there as well, as is already done for PORT_16750 and
PORT_U6_16550A.

Testing: the series above ran on Linux 7.3.5 with Armbian's SpacemiT
patches and an out-of-tree Bluetooth device tree node (mainline
k1-orangepi-rv2.dts has no Bluetooth node). On tty-next the change was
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
 drivers/tty/serial/8250/8250_port.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index b12aac3d1fed..c8b49216bcc4 100644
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
-- 
2.47.3

