Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708282;
	b=URPyFjYFG87gXDn4ms9RNoYcNfPfBN+S4MVShjRzjfCid13UIalpFUAxlC27l4/+Zqq/
	 35HQtN9Jjgy6kt6zStwCGyxiMZbHPFeOu/m655QUVDh24JvghlmUgHe9ZcnbReOWZxw8j
	 mkrZPUEhOs3Wh8GWI9/ircLWTx+vwM0ftZy1bmSNRQJej8x6ugv5vMZgcO243Hx/mb2nV
	 gDhkYPbki02i7QDTozkQyORAoaPtCYeLvzwTEMSHcqOdcop7wFa7njPChhz6dNTo1MmqE
	 twaIwxRRkw6eufrgJK48fqhQjRJ9TXmNzNsDL6fWkuX00YghAE9OpQv/tXR4F7KVWVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ILKVdVjTno5QGR6k9NcF5z31ZGEIpKwb0617PhcHcio=;
	b=Ll0CaHxwxheLrqiCVkKBqRuJL/qm1FvKu3IFpiUVie/NzeDVMlTImbjvYfW/ky0DOeqd
	 BrnvEgVbIsDxEbomyMJFsUJrBdDpy8iei48sTV9LZr8z3kXlIkZMBeXxBNBJMhfJ2DRnB
	 fVrHNkuVpc33YTM1vLxPmCMGv6949DMVNpLyR7qGfGN8u8nKq5qvIuIB1keFifLcqAEGI
	 aRBV9aHICv8AUWFkvUtDrenfIZ2h7ZLss082qwTx2XSUfCT1UnTKHFnsm/4G4nWcTiYRP
	 Uxt4s6REOtnOIc2dM2tBD+gKCmq/gOvzY14qKDcn7IncTX9JHK+BZVrCoivnTkEC8Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=Z6utXxLV;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B493606A337
	for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 19:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B493606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=Z6utXxLV
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso24830175e9.0
        for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 11:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797708281; x=1798313081; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ILKVdVjTno5QGR6k9NcF5z31ZGEIpKwb0617PhcHcio=;
        b=Z6utXxLVY1ntGJJH5q/dbMEfVw30rrRD0Wl2jRe8aVCIYWydqKQykH5Bj4KuYzmgMq
         VKd13/xtciwyxq+1MOG2V4M6pinxjTUYlKnKkk6D3gjpCFJTDvqO/DpECHeDU4DHCrN6
         CRN7otS39u63ZfhE8YIuoMp0K+dxSmIOt1rYvZsvTFzfP1KTZdmfb+kLRaRNbVft4uTH
         hvO0RjHMsqQFZ/eARP2FJ+Mh/rKGjptC4cjwz8kAcuyrEo8ILIM+Q5Yt7zppA9zyyIXC
         dqwCIyWgBANMDb1NwLc3QIElREqwWdUIogbs9pHGlWGcsOThunZ0YzcmlpAAybJCNgWG
         +mEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708281; x=1798313081;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILKVdVjTno5QGR6k9NcF5z31ZGEIpKwb0617PhcHcio=;
        b=EF42IOkZOaY+xZ9BEqLtNOUP4fe0+pO/A15R7aJHQjwLh4oPqndKW7VRTzCG1NtpKc
         40C/g0FJS4JCuVZTmfsMYyQtEje8C4f2gIY+NRbVSwNifLfpXG0KX/nnmkxUCmDEavY/
         B8GbjIiW5wRAwNzwQNmusgT5vJPz1YOxe2piINb4+h9kvy5/006Ymdj7iIDr1NbD2nT2
         5ybMVKoSlEZCYco8ntZmrtUccog6gCDKsdmaGwlsAtn9NHwRzxAflisAt+BlpY0KsMaA
         iBEBOHeVO3xgxR3goMYHG5LgThsaRliG+E22DFsQMliuXDkvcHxHddpr0wzvaJyrNOaY
         SPcg==
X-Forwarded-Encrypted: i=1; AL+hErE2SeqNSkpCig8dL/ULl1wSzGL7DJhUhS0gnisqc2X7iPhlrSV2E8tHiKAbPU4+xXqQapV+MATleA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEj4edkc0A1wwDRGmDxkfPJpalFL7WA4LO9zGlXXzyWgkfWAVuI
	YooWWsQgBKN1/y4PWg8ek6kiv+ZQhL8PUju4J3PcK3XS6+zrdx4I+jketw4r5rdmjrOQE6nXdGw
	C/y/t0+A=
X-Gm-Gg: AZFdTZfxtD8kpFmUbGalzq28vcmX+ma11SBglbRIyZy9hVexwrYFgQzk2oJ/KJKuMaX
	S9U7o76elL2mU5OVSW7gZlpVPlYJ2H6Iqp2AQsPQ23kR4j9Y9y2OFoXNrSBSSkld7Cp0oQ+gG++
	bSsBRpdpHG0gQbNZ+DPlyFVpQVrwlImPMo/wC+UkGaJKVwF8CwbklbOrai31Z+cIfRZmdZLA3ER
	VMnyaDexPo5H/yXm/16/pgXoSj4qMe9SKX5S2oeWBW+cwZgeT/TnXmtvhYM1jq5vqxHeqYY+xP2
	VB0FQgBNp2lMRblOAPgxA/2/68qsU6exwOIez1J9GrFqGCjm2XI+um5SniwsRwfoylxmNr4rsdD
	uqrwO1xkH4oJQ/NdAWKtwPpC/3iRA5oW7/CW37BJSN6/sgM8P5sGt04oM2CCOAcQbj8B9eA6JNx
	g+EIp0DxCnCxwyo4jhY9BDwGeje5v1FdbYnwZpl+2Cm4iilDx07W49A+6McKGn6mNWInYu4QqMg
	SAbpOboX2upnUZXg2HYGN5FjYlQc2dcarsuTIrqJ1VZaJglidFzF8I2Yt1KVsLFd/pbhvH+c3Q5
	eRaglSjvfSE1Fbh8VQXKhgj61LFUccuvCVSPCMllvjQSpQNisg9gkX1IFscYHcnMBYcHgFe8fhT
	AyyN+u7l/2UnQUHSG6WtQeqawggKsYz8YMbPNvqzTYWMFctWWehqmomRm5Fgm76DEOYgo+A==
X-Received: by 2002:a05:600c:8287:b0:4bd:957a:b3cc with SMTP id 5b1f17b1804b1-4bdb2597d9amr43298195e9.30.1797708280803;
        Sat, 19 Dec 2026 11:24:40 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm3599496f8f.21.2026.12.19.11.24.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 11:24:40 -0800 (PST)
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
Subject: [RFC PATCH v3 1/2] serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs
Date: Sat, 19 Dec 2026 20:24:32 +0100
Message-ID: <20261219192433.98708-2-varadi@v-m.hu>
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
up in enable_ms().

The problem was reported by the Sashiko AI review of v2 of the next
patch, which adds UART_CAP_AFE for XScale UARTs [1]. It was found by
reading the code and has not been reproduced: I have no board that uses
GPIOs for RTS/CTS on a port with UART_CAP_AFE, and no in-tree device
tree does that for an XScale UART. The change was build-tested only.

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

