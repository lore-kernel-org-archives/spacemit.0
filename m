Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720933;
	b=zUZ8GreTvT081vN7NGKCfW48fEilaeBvNe1T2WsR55xELo2AqzUM9sp0obqg7u77sDTa
	 AUBDqz6I73OBm+cSNyDvEyLwyi9mi5Aq9LCD/EdcMhphz1LF5Qh8Xl5HyVGdB0iKz4tem
	 sgd0zRJq768eKEUwgMD1kI5msB6i7KIRVrtJbNWe38dChuO1ZXtWcwHgnGJGqlk0zJ+Pp
	 Rgt3QJBaXg1/QFmcGznnqQmJVst/gEn6g9i96aLMjQgNVvbAosccY1ne/gLgL1IAvqxas
	 x1kDHdjItSDbFvTGHlHv8oEyN95d+IZf6LknxxfBqBBnU4b1vVBGr1P4DROpZcRSPwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ida4bhI7J2W/HBc7Jqz0KlSUmJm8bnTB7VF1nNZzeX8=;
	b=OedMYK3hpRDcMFsTGuUtu1ma7iQs7vzFCp65giOe4Gl3AKEu4n6ijjMMdo8fmZkMM4Nn
	 2ulmDDhJjHb7dGkbAWAVK06AhGNWnIMYXiyQBlpaYaKuEItjm10XN6d8+x7PY0b/OfKDp
	 eza8kbCuS1l2pjGbSnFwIQvOGClA0uYrXfdmQjTp8vHZXYk7ZPLf8Oll0XilaVrMSssq4
	 zeMOdPFb9o5HbWS5L42/o4mzD0C3hg/eUUkgkIms6cOh3Su+cz+pB7rdBYrQ8uX2Wfjjd
	 f9GTSeFp/QZj3D7w8LTVaJd3RQmOXwJD0PHEv9Lr9nODvLbMEka4rVDdZ/nsKpCWeHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=k9XEg6SE;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28C4606A333
	for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 22:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28C4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=k9XEg6SE
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso1913032f8f.1
        for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 14:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797720931; x=1798325731; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ida4bhI7J2W/HBc7Jqz0KlSUmJm8bnTB7VF1nNZzeX8=;
        b=k9XEg6SELolyPSD80vj1HjNVF9nJu82dFvcThDPts9vb7se1JPK0HvFod80T/cwdzY
         p5TxVT6E2Bm/UShqatLiAa756zTmpi8lbwW0QY+vyh4OndUd9FC2g8fqLKIo5sumUpzZ
         wnv1p/0L9zQVGnQbgdKhesTo/qaVFuZyUbxnKdtmvgkqsop+o2tJYX4hAPcIzbCbEUXZ
         Sy2stiP7mQjIPrey12r5rBf/yQgz1c/sFWYKUC6dEeroBXRJE246VwLNvcp9Wogmc5AG
         TlEEJf8AlLuixJua5fEI9iM7omjMt02MkIUQKe4YHDCQnUQYLWyoA1kOjdC89ZFevjva
         2AMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720931; x=1798325731;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ida4bhI7J2W/HBc7Jqz0KlSUmJm8bnTB7VF1nNZzeX8=;
        b=1qmKriZUdkfpmu43Iq4xr2wB+Sq64AopjQ5vxBUGcD1/ZyE7dPGmZdqsSQx+2fCnFE
         tLvjmyx9uFfPsfeWrt+VivHxjBAYTQOhaGVpcD/b0OrT2CVUOvAWrJpkBRCPjjKiR8g0
         vH8cMqP1JADR/UN7+WIizsDZAbAAhkpAP7jw900QARfytLqaKYJZv+QvaLgvPUI2aPS+
         PB+VO0/mObSRlmLLwIehCTyaNbyXgDKuwX8hRBdzMTXquCKz4pOiHolIe1eHudsbRh2A
         DejuNjctYm+EEgZD96bsVI+nq006m0J2dzTRZVXOvV6vVz/WkG5LeYlP8Vm11vZB7ZEE
         h7sQ==
X-Forwarded-Encrypted: i=1; AL+hErG6lEd3uAFXJCwIbXRCnaGWjeczlTVVqRMPlNns2hYuvh7dfi77uUEQixVpMTY21ShwOtMSAZMPqQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFm7Tzblhnxe56ZnEXyKGGOPzyzNc75BpPfqIl1d+Jfy3dkheiP
	Vb/vYtSZt67zu25uN+gkvV4HSaTOSaj80+GAlJSYDyo21AWCAUVMZaPVUjrDFV9cs1k=
X-Gm-Gg: AZFdTZcN/obOjWUWVt+lqRGLDzBpuJRM1Qg0QKs6cycJXBPTJvKj/Iey4rWpXX16rNW
	+wRsRXedjvWcCRMcUL1uVXfh6Qa33UC+3NFF5PqOoMA+juUN6io6iL3JFXMiGDua0cF38bJKecR
	RNe3NcBT9EvLtIawLLK5dUkaF8MD/G97mh0s7k+iVT34h6YtmdswXhJqSzsUh5gE8aR79DedcN8
	VN3n+vrPkJ2q/ra9oX7xFWFi4zAGH3l25ZVoK2ghDISbqXmYIsSdQAjqgqViutCnOY+s/CmSusC
	WhCrT4aFxjlzqD/43kiGt5ohZmE3DKJzTUXHkvpkDtfvKm0/4N1qFqOZOM83j9XRjS93SFGinFD
	NhTvxf/E7cuGeBTtYkurYVlBvt+/9jkg4vGKBLrK2Wr2/QUDo5VIsBK1ELPCmnwHJoXIVX90IH0
	t/v8h290pye27G13lPbYvth43HecO8Bn68E4HqR/3Ag9Pyu262bqxxySq9jtH5GFhD4urNcGgpp
	98YWuIoHABQ0nxDaWP62LZ/5toWc8NMWNbAuWDSZ/Na8HKCM+1T8bYqw/BI07+ojVuainIJaj+y
	nCJKjCchsWM43Fd5xJo9ZA+M19K/xb2wu+FUnnCLdA6b8Kyn7Epg3yUX5j1ohHK4EbprT7NC2fL
	Tixn03plArTdOGvlrYNOLBIKZ+sQANKycpJquD0OCB7ZdeE+e
X-Received: by 2002:a05:600c:698e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdb2569bacmr54492565e9.19.1797720930661;
        Sat, 19 Dec 2026 14:55:30 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm97714425e9.3.2026.12.19.14.55.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:55:30 -0800 (PST)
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
Subject: [RFC PATCH v4 1/3] serial: 8250_dw: set UPSTAT_AUTOCTS only when auto flow control is on
Date: Sat, 19 Dec 2026 23:55:20 +0100
Message-ID: <20261219225522.14866-2-varadi@v-m.hu>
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

dw8250_do_set_termios() sets UPSTAT_AUTOCTS whenever CRTSCTS is
requested, before serial8250_do_set_termios() decides whether
UART_MCR_AFE is set. UPSTAT_AUTOCTS tells the serial core that the
hardware handles CTS: uart_softcts_mode() then returns false and CTS
changes are not acted on in software. Commit 0a6c301a2db2 ("serial:
8250: Auto CTS control by HW if AFE enabled") added the flag because
the DesignWare UART raises no modem status interrupt on CTS changes
while auto flow control is enabled, so the software path cannot work
in that mode. The flag is only right when UART_MCR_AFE is actually set.

serial8250_set_afe() leaves UART_MCR_AFE clear when the port lacks
UART_CAP_AFE. On a DesignWare port that is the case when the CPR
register does not report AFCE_MODE, or when there is neither a CPR
register nor a cpr_value and the port is a plain 16550A. With CRTSCTS
such a port has CTS flow control neither in hardware nor in software.

Set UPSTAT_AUTOCTS after serial8250_do_set_termios(), and only when it
left UART_MCR_AFE set, as brcmstb_set_termios() already does. Update
the flag under the port lock, which struct uart_port requires for
changes to ->status. byt_set_termios() in 8250_lpss calls
dw8250_do_set_termios() and is covered as well.

The next patch makes serial8250_set_afe() leave UART_MCR_AFE clear when
RTS or CTS is a GPIO. Without this change, a DesignWare port with GPIO
modem lines would then lose CTS flow control entirely. The Sashiko AI
review of v3 of this series reported that [1].

This follows from reading the code. I have no DesignWare board with a
flow-controlled port, so it was build-tested only.

[1] https://sashiko.dev/#/patchset/20261219192433.98708-1-varadi@v-m.hu?part=1

The change was analysed and prepared with the help of an AI coding
assistant (Claude, Anthropic); the submitter reviewed the result.

Fixes: 0a6c301a2db2 ("serial: 8250: Auto CTS control by HW if AFE enabled")
Signed-off-by: Imre Váradi <varadi@v-m.hu>
---
 drivers/tty/serial/8250/8250_dwlib.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 2afe6c52ac19..908a21428570 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -92,12 +92,23 @@ static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios,
 			   const struct ktermios *old)
 {
-	p->status &= ~UPSTAT_AUTOCTS;
-	if (termios->c_cflag & CRTSCTS)
-		p->status |= UPSTAT_AUTOCTS;
+	struct uart_8250_port *up = up_to_u8250p(p);
 
 	serial8250_do_set_termios(p, termios, old);
 
+	/*
+	 * With auto flow control enabled the UART does not interrupt on CTS
+	 * changes, so CTS must be left to the hardware. Without it (no
+	 * UART_CAP_AFE, or AFE left off by serial8250_set_afe()) the serial
+	 * core has to handle CTS in software.
+	 */
+	scoped_guard(uart_port_lock_irqsave, p) {
+		if (up->mcr & UART_MCR_AFE)
+			p->status |= UPSTAT_AUTOCTS;
+		else
+			p->status &= ~UPSTAT_AUTOCTS;
+	}
+
 	/* Filter addresses which have 9th bit set */
 	p->ignore_status_mask |= DW_UART_LSR_ADDR_RCVD;
 	p->read_status_mask |= DW_UART_LSR_ADDR_RCVD;
-- 
2.47.3

