Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720935;
	b=n35adyojmTKbD4srr4oE7AOJLpSvCG2JW0OxPj9Z2DqbvOpbDC1XLzKrzM9+OPtP3ZvP
	 f//oQmCSPzY2ey7jcB4Ryg4s4lITDeK9AVpp5mFvrwO73qhuAe3p/dvJPMV+Gxvo1rLCL
	 PrgmcSyxFM32rcaMHux1jlGde2mhI3H/hvdENxyNH1xWva/0cvNELxy1/wrxelxAndCU6
	 2ThpZNfFTQ+WfulmmNZ7fNE3naEDtCbHvl81nsYO9MBythImeq6G8Xx3Guf+fGpgfZuBP
	 aDe4AzrSEEQnNTYshOmIz7jdC1g0G2y4FwlQOE/khwdibRZVSLrV+zRqPwebxv7UFXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=06Wdc6Z9f4cJbQ5g2PfS+lQtWlpwlWj027paTDQk5fk=;
	b=im5TFtrhHpJ9DVIr1YXbqy9KKCIv4vuf66oJfWrUIZZBCNp6NnIc66bPoq6/zDx4qvZx
	 jK/cRQJIgOs7BtA1qozu/FvZWMY5zulQdBF/0TwMxZPfLNDR+Ef1FHT/QwqQpcjpSskA2
	 ZGBNk7aNHbu6U2rpB4+/7WfUJOoBgoFe5j0wolc7hfqwMl7/lQOkZ583AbgZAWQ0MX42s
	 whi2uhDiH1WwFQb9cDk3MSnpidZrbDIwVuesUJE7euu6KZ/TpnNSqidShGl+huqsyR8IY
	 sJahMMQcm/6/t35g7enSqWoHtZ4D+bREbZ9T/CZu95/hrfRqIXoyE3PrtIUEVdBu/1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b="h6k8/ZSv";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678FB606A33F
	for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 22:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678FB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=h6k8/ZSv
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so21851315e9.3
        for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 14:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797720933; x=1798325733; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=06Wdc6Z9f4cJbQ5g2PfS+lQtWlpwlWj027paTDQk5fk=;
        b=h6k8/ZSv0+jYtqLwKIFHvnyf9kMB/MF+8LhbAdyFIE5yc7fM2kaorBC7t16nCnaPDU
         JqFQnV0U3pNs7tr4xOtnLM5jac7vOMBRlmXVOumDuu94uWY4FUx/ckuhGCGFw+LyeZHs
         Laz98V+/vwhFtofJJifwUhWyL0P4v7guYQ4WdGPut/LtOspCAagbkTxSoUwo0O1tO5qG
         VvDWC0V4Wp/Wl8Piysvd2bwDCkG3KeVYCaWCXrPu2qrWpv4xQcOab4TICpJkSFw7so9O
         CDwJ1Am62ACRSdouFfje3IsrIb8jhqLrgx3YZpKi0rLuyV1qdyjMmJzDK/64LVe2aeYv
         ChcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720933; x=1798325733;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06Wdc6Z9f4cJbQ5g2PfS+lQtWlpwlWj027paTDQk5fk=;
        b=A38YIqSn2rKp9kcFlUS7c36ihaa/1oLjncc70ROcB6ClREIn8hQwWYAO8zpYW3AgzE
         pMgK5foGYX3HR3WtgB7qn99L3aD0xTkzagsNbL5yn/ww4TmMw7UndkDLdNlp2SdaALcu
         f+XP6N46NYVTHYfTh/VLggBEEWyri8LRvVEs41ZLSX0J675moNrlgGjwcEFwf7GLyh7a
         279UV8SzPO1frfB5IKxo/spM2spq24HbEiR7xYo8x1R0WP5jkMPo4VIGZuez2DcCM8CC
         GRWHqyn6vlF4WCTeX6ysvbV5xMFEROWqhv16wt1tXt7CZh8dSz9jDeI0pfeA+a8P9m1/
         L2ZQ==
X-Forwarded-Encrypted: i=1; AL+hErEfQun8uF+8oP/WCUZudO0Afw1SMZeLGOy9bcpPVl0cSnXJEjEMn7uEj9iiq1aMNZx2DQaFpmMLzw==@lists.linux.dev
X-Gm-Message-State: AB4q+uELdUfRQ/tGD80boNYh2hosvcq2LJBlyVl69L5alsSWJHfdLjCI
	mTpAwigNb5bFKKZjXM6oU7Nq6PGU1QL3CL9IppGu67DP9Oh3hPaQigWIj9pH/FpDJLY=
X-Gm-Gg: AZFdTZecJA3fKYUQbpPHQjEUscKEjtLe9cq58rxMvdivkfSF3lgbIVXDOUwsYJHcvUQ
	dPYBFOOnCr54nprKUmVj3uGoBKQtXzrKaXjaCuVdVf66P1TplJiQ8rfmzNfaEBBxU/8X4jZfcwl
	pTN0buwwvTma8eyrtmAjndYvAq+C9/z6DeVAuRAXDWEmmUfbNjKIWqA+2lS1XsRJUT05cUKCTpo
	A8HnrRT4Nb+NxycJw+ReMltrx+cSxtYCLp3n+6s0I5uouwxZb0c/SL3Hclx9D5//TR3hFXVST2o
	oeQDOYePUP/kbudWtWOp0z/YPdKkvnqVXIJjyZ+3LH3uNeue49RazsijEmG7IaKCk6dlIyFaSc8
	rjy4Ldfk8L/zxTcqzv0BbCFin0dYox28Dbnlq2U4JW//PO5raIMp9I5fx38YmQ1kXTFf5ZWrUHt
	RTgUQGee9T9SUOre8rO9UO1TtM8O5PgrS4TVWahCPs3l2FlBGxyWFh/4X+Ju96kg51pmVv0+Vkc
	8BZLQ9OadCY7ldRbWZabskFrveA2Hd9Yx0hbX5CJn2QcpCDuJPZFkxeAwIWZ5kuSY0634+zQ+D7
	Q4xnm9bbDR8ZSwFXANcIKtMZZK7/VDhFBdaJT2FOZAkr5Ypyqqx9G764VRamRg9CIkR5dA54wmz
	8LD66sOa8PpEO1oLAxky59HFAJwbZu7I1gyjWcMdVVpytkcv3Sm9MEJ/o9tQUANt5YNNWkw==
X-Received: by 2002:a05:600c:2a8a:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdb77576e9mr14286195e9.29.1797720932678;
        Sat, 19 Dec 2026 14:55:32 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm97714425e9.3.2026.12.19.14.55.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:55:32 -0800 (PST)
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
Subject: [RFC PATCH v4 2/3] serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs
Date: Sat, 19 Dec 2026 23:55:21 +0100
Message-ID: <20261219225522.14866-3-varadi@v-m.hu>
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

serial8250_set_afe() sets UART_MCR_AFE whenever CRTSCTS is requested on
a port with UART_CAP_AFE. MCR-based auto flow control acts on the native
RTS and CTS pins of the UART. Since commit 4a96895f74c9
("tty/serial/8250: use mctrl_gpio helpers") the modem control lines of a
non-ACPI 8250 port can be GPIOs instead (rts-gpios, cts-gpios). The
native pins are then usually unused or muxed to another function. If the
native CTS input reads as inactive, hardware auto-CTS stops the
transmitter even though the CTS GPIO is active.

Set UART_MCR_AFE only when neither RTS nor CTS is a GPIO, as
omap_8250_set_termios() already does for its EFR-based auto flow
control. With a GPIO line, flow control falls back to the software path
of the serial core: uart_throttle() and uart_unthrottle() change RTS
through set_mctrl(), which drives the RTS GPIO, and CTS changes reach
uart_handle_cts_change() through the GPIO interrupt that mctrl_gpio sets
up in enable_ms(). On DesignWare ports this relies on the previous
patch, which clears UPSTAT_AUTOCTS when UART_MCR_AFE is off.

On a port where only RTS is a GPIO and CTS is the native pin, CTS moves
from hardware auto-CTS to the software path as well, through the modem
status interrupt of the native pin.

The problem was reported by the Sashiko AI review of v2 of the last
patch of this series, which adds UART_CAP_AFE for XScale UARTs [1]. It
was found by reading the code and has not been reproduced: I have no
board that uses GPIOs for RTS/CTS on a port with UART_CAP_AFE, and no
in-tree device tree does that for an XScale UART. The change was
build-tested only.

[1] https://sashiko.dev/#/patchset/20261214133342.69714-1-varadi@v-m.hu?part=1

The change was analysed and prepared with the help of an AI coding
assistant (Claude, Anthropic); the submitter reviewed the result.

Fixes: 4a96895f74c9 ("tty/serial/8250: use mctrl_gpio helpers")
Signed-off-by: Imre Váradi <varadi@v-m.hu>
---
 drivers/tty/serial/8250/8250_port.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 5647ea54d585..b12aac3d1fed 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2717,7 +2717,15 @@ static void serial8250_set_afe(struct uart_port *port, struct ktermios *termios)
 		return;
 
 	up->mcr &= ~UART_MCR_AFE;
-	if (termios->c_cflag & CRTSCTS)
+	/*
+	 * MCR-based auto flow control acts on the native RTS/CTS pins. Leave
+	 * it off if RTS or CTS is a GPIO: the native pin may be unused or
+	 * muxed elsewhere, and an inactive native CTS would stop the
+	 * transmitter. The serial core then handles flow control in software.
+	 */
+	if ((termios->c_cflag & CRTSCTS) &&
+	    !mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_RTS) &&
+	    !mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_CTS))
 		up->mcr |= UART_MCR_AFE;
 }
 
-- 
2.47.3

