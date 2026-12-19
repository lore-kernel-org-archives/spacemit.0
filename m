Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708351;
	b=RD/UaIuc/M8rilVON/+JYwLoK/hPL45SdMQ1fIoIe/sRgUhc7j0Qij2GUmenBOK7U6vo
	 0LOK9JwNYsyJLU1xsesdBqL+9f1YwYVhwPTH0dJHBr8ISmiv5+jHBwCRgvSjyer+I+io+
	 cylkxk5ve2L2M2knux/cH96P/rGWyNLtgDmKX/T/p3znmaFg8RSwKCgV3yoUlbHbdbsIN
	 583MprwSxhlZVybss1No1jHD8jMVyt5asW8QkZTKFWH8UaCwx90ViMXMtQbvW/O94T9xd
	 MwpjB22bjMiLfI/ZGf0JGWsHUIXKLi0Jnvk4k8XQu2QnI3XrrsXZEXHLxxJSpAnGiOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
	b=HoZemZVqb+jKS7e/JpUSe8DGQZa3jHrXymnmnswHzScUiiXmlIuaJk+lxW/VN4PeJ+2S
	 hhM9AjdkHsRSqDyh8ulR9cpSsxpo8rnm9weXWss/dkWOtjXWAqPHmZ8dN9S+ccYn8vp/Z
	 6XxZFylK91UK6zWiwf3eKFq70euVszgDZuRcrhXkzQVt7ZF+IMh9OggYeUMFtqXbrsECv
	 EALBWUQ439R7v34HTqjOyjnoN/fa7I9XsgA7GZdqe8T6pEWik8eSs2BSJFzbiws4ATGzF
	 EkYGg/bP5VvpBmT5/1dAI9jZrKAaQNPJvUgFiqXRTqoDpHfx/KTQ8FSWs9xmnJ40esw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LvTMZSeS;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEE0606A32F
	for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 19:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FEE0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LvTMZSeS
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so29743125e9.1
        for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 11:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797708349; x=1798313149; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
        b=LvTMZSeSoqmey0TTQ+fcpsh1kvEA41I9NChbRTUN6nfakY1DiEWUAi/9lbfMEBIZiL
         RSZcroxyjj6Xukza3MBSESXMUfuA3zlBcx8r/ntsFUVdkwxXvSXmEnJypR++aBDZuM+z
         xYf4hdgzGZazhsHRi3FmoiARXJf1wXN0vZB+bBE/1gnSv1utCndSXivhzamRUsGzXcK5
         72OLOlJ/ckRMWZHHcg14gwvo/B7XFCL2zq05czhjyN7O9Giuu6EgbKtaNqjHS20urt3h
         hieW7yWDFHWS9n3ZlkgqTUFbVqQq9VDwog/M6lyYp2iN4FWQlQxzrB1J6XYzo68dwUa8
         IBSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708349; x=1798313149;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
        b=RnbcnKyMXuvtKvNnCci2iBYyPvEXP8BXx6SZy5ftW7UJoQMN/rTKG+uRqJGg2Ekcr0
         JEiakvF78GpMKpC8h1yYuVWUN8+xZxyfITQEOCSJQh8PWD4SO18Lg1LBJSiLaFk3lGC7
         KcDKJblLxdPPXj4Q46FUv1qe4zzEEXUWy0lC+ZoEp6Bt6Z7YNiEOYvNRu8Md34jq4Q9v
         DWPkNTMlDj/pQ3yzONEsx58BA2z3o2XM67pfwStLNLeqiIVqkgleW8fZWX1zcpXBYyCv
         kIOzBZbAAuqFX76sySefXZVMp7PFN83eEmw/bCxb0DKJe3Z3ofZxYSj4/mRfzdGxMstO
         msAw==
X-Forwarded-Encrypted: i=1; AL+hErFPiRYz4wTI2oHAE+VG5dR3Ac40mJrIFHNpzvawUVGNrjwS2PSqPNu4Fq+OBTwd9KtbAqe0xvnXQw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH9BigjBnTdo8q4Muzj9WpTVZwUaAvHJ2eK83ZCEJsrYK0wTuen
	mF923HcUVHzl5+TIP2ufPw8g0qjcJ3Lvg7H4EVGB1kix2H73qWbwTLPDby3nLZfpXuo=
X-Gm-Gg: AZFdTZeEwnWlEujFHWc1FOaiTTJL4MwjZdKfYBtQ6ojv+ShmaLna/e3oGh5kBbs2aT5
	ZfTPmmxBJzuxau9887sHmCgGlf55Sor0wImv+lNr7LoF/NzXwsatNSmzDjOR52PoN3bYwZ2z5+u
	/d9szXmqyhFJX1UZcEqluUAfBA0zkR6qZRFswtzxcB3C0UDagNmOvQjnpOyT9WJtiAbhpZKORzi
	7JzqDP3qOw6gmro0v0JZ+/59yZE1nSt5nKOJPiQLH1UmHdOdPPXFrQrMGuEOd3VH7QYZDgLePGY
	+nAJVFnti6j5Vny+08OyFMORqVLncPzuyLIdVrrsfmHkXsAnaFtmqiBoZhbpdAlc2mF/bGWs4dF
	/f0NYWjoMxoXyuDZQWBznSBpK3HU6gFFybv6ega/Y2cNbHd2iLAB0OSdtzfdcIsxZwljB+xLwfa
	DlADKmHVxui0CTv4D3deRfdeddxHZx5Kzrs7t/Tv4iFT8k6KHKSm+xV9ezwBV05jB3GC/+gs1Wf
	OTtAgLxLYJcRXCD8h4NBNW3s5U4/rdq/rJ6TVWk7UfsC1fuGVI7R6BRINNgigYghZPN7lQ3LaDk
	2tUslMH2ozpWi7rc6/fPjS20PCMs5Nf4E+LSUbu0mlPAYGXi9psJQRZ5fnIGtdPMmAuTgWQ6cdP
	pOCVBulG8zEHqKgQFEO02DRPDF0GYd6zd6ORNyZWtimBerLyK
X-Received: by 2002:a05:600c:3485:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bdb2545b2fmr42014415e9.9.1797708349337;
        Sat, 19 Dec 2026 11:25:49 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm3599496f8f.21.2026.12.19.11.25.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 11:25:49 -0800 (PST)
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
Subject: [RFC PATCH v3 2/2] serial: 8250: enable auto flow control for XScale UARTs
Date: Sat, 19 Dec 2026 20:24:33 +0100
Message-ID: <20261219192433.98708-3-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219192433.98708-1-varadi@v-m.hu>
References: <20261219192433.98708-1-varadi@v-m.hu>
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

