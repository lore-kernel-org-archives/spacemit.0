Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242407;
	b=gKtOMfKfnltjGQ9Qwt9IHiYgN3eyZWDq+92WMYRrboHOnFQnDxyTYkEVzMZjmRCs/hGZ
	 MCDXX2LnSnX0qg6G7hPRO4LqOuhGyiCowiT9UvJv07lyd5XuNoHCk1OhjlEXsaUpzhgRw
	 ZM0CbxGehb8Pmmj+bgl+p3Iz2vtQyt/IuKi1mnoJnU7uDXAHKiLBJf9MoGaM7dwDGt8Tr
	 CQvJXxilcSUTkbrPRUqWJz1CgNCwlzmVAss+IwfpCvFp2MlqV7ZxP40T3bJ8hIGEdDC0P
	 nBRqA5FWa7Vr0fH5lQdMPXxQrJyu8MySnX74WgnhGwOlhzWV4t+ZXNdNMSum+yy3Xkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j20KbQTGhAY6BSAJ1gCbtPD40WcWO1nOzpGm9+p4U40=;
	b=ktoAy5prMjxmzIAs6I5GLmEZEZekor4g38xfV3wzWLmAUoUncIggYP6L5Bz5I8wbtgE3
	 oMmz3OyC/P+aFnA01A1mE6NWY7OnbafrKns0qHw1rMtOjbiAG3M2afj0Ca7jezEySGIIv
	 tCoigWubPqVbGlf4x29fZ9c6PWXSPothmaMryR/GkPh4EjvnW2ixfNDyM9iCUwe+ZHwdQ
	 +EXr/9PGqv6GZkW+qNn5aUqqaPUIsmFEgo2LKPla+JKCacleTUOHfSRj2E/CyiyrR+lpQ
	 XbnncNPhqEc+dCj+eK5heUQMBswoUCTZJbxR+KKb5m/fuMjGMI/I7m2X7VMAx1NqghQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=nAhB4mpp;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7F0606A336
	for <spacemit@lists.linux.dev>; Mon, 14 Dec 2026 10:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A7F0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=nAhB4mpp
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2235144f8f.0
        for <spacemit@lists.linux.dev>; Mon, 14 Dec 2026 02:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797242405; x=1797847205; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j20KbQTGhAY6BSAJ1gCbtPD40WcWO1nOzpGm9+p4U40=;
        b=nAhB4mpp4WJnWcvyVKxDtV6xvRWyA56arFwXtXDd5GCQC/TvQ0nRgqV5NglWmywiLQ
         k9X3BY89ly+Gevj8B/yFiR6nQsMlVmhN6Yo9AFqLJATd73HXqISBI+eq6K0ZYS4Kybif
         8Rf5yNZYypNH7qqfuKTN/hXxdH/Ayio2VN1t1XU08KV5fkDX4E60n0gYHnwQe6T0wOqT
         jPTucpPEm9F4zWTCa00c6Cu/Ib1mEEuSpxczw2m4xHqkXFWbTsj4zAoHyHCfY0fRCgbn
         gJ1qyvmc5obLaaqZwCBeEbeSJ4hRVJBudumz4+RdwJnW6HJX+HmEen1H5bOhXTyh9DHq
         UczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242405; x=1797847205;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j20KbQTGhAY6BSAJ1gCbtPD40WcWO1nOzpGm9+p4U40=;
        b=bE5/Mk6rhFHpJuAin8vMJqMJXG3tOkciYbuuC1OMgxtqvQzZ4+Rnh5Z9XY+7Q/iCHm
         IrgtEahLMa0Ggy9u76I4sgTRzCeYF2tEOmuShQ3WcZxWiEnqEbppO/4JLjIzRl76NjYB
         yQhFvvdw2z+neUiAS/rDDepJHOXjx7YYm02KkYKR9uy6tqZr/RoNfmWqWLKk84EzbGDn
         TneuLT4nTqmzRKG3BDdFQwbHjBO9l45HsSAbv3E7kgomcem5lkjrv27OJ+lNBDdTcumM
         JZGjMpvAMwQIbBs/Bi1C2feP15g2b8ceoDY83rlexyBg8mhhKCs2xnwXRPn2hMqzY3Sn
         xAsA==
X-Forwarded-Encrypted: i=1; AL+hErHGpEeJ2wKcsiNtX2nfcwj8nPCkpdicn0+uSSsoSe+Az9cvHM+/dulJerGCAtHvfIjDeRwwwd1aQA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8TbVWmE4L0jzSiXp8fCRQZDIg4xoeV1oLQbZziqRqp+ZklAzEb
	LkZWNRiOGmsPkrVa34Hs/H2VxgfbuX03FwnHJOUdjqFLOpHiuHGhBK2OHmSbvoS52Gc=
X-Gm-Gg: AZFdTZevGnraMdi4UD6UxQKFIGZ+PYlheVtml73KPNNaKNU5FmXlCALPfmSEK1S3q+t
	5+XZJA5KxRgzd87Jzrqh160V1BShFLYDpg/FJLVaWC0PWsHhq74M2twhIFP1Hat7OqPU8hpkPiG
	FffP2z3ee4XB4Rq/fWsWko9Bgmo92F0yo4eGlt5tHVjVYExpJ3OmCYIm5SOgvDJQ53QoQw/20to
	Y7YlcedMAisWUG0CbIcmLUpX8UW1z51X5aPPY37VhsRJ3qNRKL/DVCUMeJMLBJHoHa92/xl+xQv
	58SerLnpBDeY0H96W7faCJubZvLtzUt/N20z7HzBoJ4qiZ6x1NHBJgwrGiehD56SikPk3T003lf
	9uH5ZAke/VyTktR/1YrbE7HNIR0gZ/CUqT1aRJwmgWkJQCdKcCuli0UusP3j4LfalGldyQcvHHe
	uNe9kOJp2NghLA/DqPMT7Pjvtc8qk6j/XZNCYbr9rCt9cGJaARS8KMS/qm9fR7HEVpBIl51j9hw
	m5NxY+0h7UzkGoGirYWaFIaylMFi3jxMEvYvTstdSclH7E0BraPQE3vMiB+NaG0bfL0uEYstbcE
	8XCD/dsB5huuxfkHBcyN1vph5ZK04lzgROucbfteoGUaGFsaHqV/t31f8Fyc0WJgXmtfniv+VfF
	izqH2J4Vgf+PvThrDdBr4aEBONlE=
X-Received: by 2002:a05:600c:3508:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc34d23d5cmr115581035e9.15.1797242404361;
        Mon, 14 Dec 2026 02:00:04 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd815efcf1sm81671615e9.4.2026.12.14.02.00.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 02:00:04 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: [RFC PATCH] serial: 8250: enable auto flow control for XScale UARTs
Date: Mon, 14 Dec 2026 10:59:59 +0100
Message-ID: <20261214095959.40902-1-varadi@v-m.hu>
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

Testing: the series above ran on Linux 7.3.5 with Armbian's SpacemiT
patches and an out-of-tree Bluetooth device tree node (mainline
k1-orangepi-rv2.dts has no Bluetooth node). On this tree the change was
only build-tested (riscv defconfig, W=1, no new warnings). Not tested
on PXA, MMP or CE4100 hardware.

The problem was investigated, and this patch and changelog were
prepared, with the help of an AI coding assistant (Claude, Anthropic):
it analysed the boot logs and the 8250 code and ran the boot series on
the submitter's board; the submitter reviewed the result.

Signed-off-by: Imre Váradi <varadi@v-m.hu>
---
No Fixes: tag: I could not identify a single commit that introduced this;
the XScale entry has never had UART_CAP_AFE.

 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237..293832c6a 100644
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
-- 
2.47.3

