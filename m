Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720928;
	b=yG5T3czR2G7TIOTyaT4kUgNlhyIwTtmfOAduYv4GS/PmuKId2rtyXrVOVyKZWFfMPLAs
	 INOeGO4XHhOvM31dCZwxLG5adlh3wcfUdEGNNtv3xTWRKXAOTamJCoydbBrfmqhRtk5AU
	 i8mgxBQ+DrvDF1880xAXLBTGDv5yXdASROh/I1Kh5DkZghOPz2t3IP73BiXzDGCPbj4YN
	 1O8Ep5LkGCjDBM2lhCxt1QpIOrD310xt+pBcHE449Y3Iw+0okTLipyM116Bi6bDCtvmsK
	 SWux+8LJeXymB1kLD/BJIwnn0+LtJK2K2DtyV3WQS3eroejqjYOSTcsP3iaF6blQ97w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XidhviJ8FCsgO1+C1FKVhkJLeGgU5qW5zykH29FaZ5s=;
	b=m8CuJNgXb/BCYMSgypA32JAiMTeojucICVOle3haq/+QD0wAmQlSRtimnrZJqvlikOSP
	 nAQlvCH7v66UPF/4yk11oHUVu/6iv8m+ndSqdBxDeSWs7glAUWs+sTEtR+9ZtovOpMIPu
	 uFwyx52AsLydVZXS2s7ncBIi3sYqJYOmbEwJsRYxQMGYY2lDlZihZNqxuaPD5cFQFjGc8
	 HafluTl5lCD3YVDg5TtbuIPREIZUWC2DuZ5qkNPKMQcgSWX3TnO47eaZ01Sof/VMrToe6
	 VtwJfB0pI6g4p0z8psrt4lFTUcQqTeIb2hmB61jsfUtJyRasFtFzjUi2qBACCGtDTuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b="Yr1MT/nO";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009B7606A332
	for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 22:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 009B7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=Yr1MT/nO
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so28669565e9.1
        for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 14:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797720926; x=1798325726; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XidhviJ8FCsgO1+C1FKVhkJLeGgU5qW5zykH29FaZ5s=;
        b=Yr1MT/nOWZXvgJxjvit70BCGz0xdFJQGz24PO/1rUEgMK/Swv0hi1j1kRkuzvZIRW/
         Ds9I68XudrSa4ltSK1LGp2Z0HN60/h+sYrYg93MiBlO/cOVIkaTabti4Tk7OHmNf7FkH
         rZJZx4WtJEMZREM3zi1B4F3atqykpyp/kaQ/Rk+vJetSWGh3K+ThMVQA4CWDjAPeOnQc
         xjYqHu/0Ky6lTgztnmLolJPwG4M74PqmQK+rZPfPJFfP/GDAUrsBI1CQ83lRlgSGowMw
         rk/3lXIW4aRMN2b2MK0sI5h3r+Baq1s6qfJlFqva8EGVmijEv9OcB21zZcFqvRM7zqmH
         fyFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720926; x=1798325726;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XidhviJ8FCsgO1+C1FKVhkJLeGgU5qW5zykH29FaZ5s=;
        b=kR5Tj+Mu8lB9rOLPGq3Umu2WTCYZgMi80hZvklSusNKBgMedzqUeD8Euu62shSLE92
         LePuIzErSJTSpy65t+7QLUbLqb16YogA3F631zGeW5N9c9+DRCj6lEx93PHuT7VooIz8
         MdFw6AyTrfgjFKaf/sV0evI1vemE34dVkHHSuizqJz9IGG1cZl/TYyDl9w9YiZ2gwl7c
         fv09WWTKeZ3lMSIVFK+sJaBgk++S0vctbr/7JvSBY3R5y2cWPrqNTiuZNjyWFHzJtJ6K
         0dHxeGaY7IV+H2/q3Law1bGN0geVHgUeUNon3/mXLCp8REnNw5YrHseIFYQKNsC4GfV0
         hGZw==
X-Forwarded-Encrypted: i=1; AL+hErFSlTGtR3EhZOdYdRSI6TLBp6P1C2ZLiZPjizH3h579akaongY5YX3hf54b1YM9l3xQGLVkyHRIhA==@lists.linux.dev
X-Gm-Message-State: AB4q+uECrbRVzb1hC60q/fKNiHnX2EeJLHmcQXBkhQYrVsNfs93EZjih
	7H9tfKudfq5sUqyfcNYeF+ehIQC2M5lPzgwixkWydgTSc/GDFZsEsuhRcx5R/OAzCGw=
X-Gm-Gg: AZFdTZfAUPwK5EGpJ1GaTdfbvU05ypT4/XjeGDQUNs6z33OxK+58usJZGChnXC8f26o
	Jsh6uywPpHnhG4reKilN91hWrhVQ5DfY/kG4CB5+TFRhhKhOmKTI5lUmvc7mxBew08w/wIk7ELQ
	PIixXpxY+lXecwMVZfUngGXXHBNO2unxN+LRWw2QuikyMZNl7a0Oqv90/oVHN66EFTA6z/HnlVX
	lKYHH5u85I1BUIUJSF+PDv4pc3b9ARtLZ5DrWpAydG9r7e4Kf+BcNRt2BRm71yMJUm5rc0d+eMX
	kyeg5S4l60s4oV4CYAbB5oRctOHTkDwoDRrVhDIrL/aTOhPyRWl1DTnG9B+63a+a8Fx7fF+9+KJ
	93c6BNHCX/nEXu/hG9QvhbhBwSvZZyJ7+ZA3ao/vDz0taduCDlVAcLX+XDspWhvDlTdU0ka6xWl
	sYAhEkZ1bGQaeFcTc0IVqc8rurDXrMYNWhvRFuoY79lPY0SeFy8zY69mzuBFCn4kojAFNnJr9S9
	FNoKVciVVIg1YU16QroYygt08CYOW5oehs91MQzB8gGu3lCL4YvCGkPIETt4kcC0rVmG+EWaIOl
	Jl2gVA+fGq7jAgTAKdi0hpSjuhUo3IX8oqntzZngJ6kHr+378Ig1S5BR5uT+GjmqlnotduFnvy7
	jDqx4wel67oaw2GYIIyUsApXQ6nwwTtllR0lXk0hgHIply3Zwmf6svb2Dgki9c7guoR2pzw==
X-Received: by 2002:a05:600c:1992:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdb256baa0mr50124675e9.29.1797720926159;
        Sat, 19 Dec 2026 14:55:26 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm97714425e9.3.2026.12.19.14.55.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:55:25 -0800 (PST)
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
Subject: [RFC PATCH v4 0/3] serial: 8250: enable auto flow control for XScale UARTs
Date: Sat, 19 Dec 2026 23:55:19 +0100
Message-ID: <20261219225522.14866-1-varadi@v-m.hu>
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

The 8250 core never enables MCR-based auto flow control on XScale-type
UARTs (PXA, MMP, SpacemiT K1), because uart_config[PORT_XSCALE] lacks
UART_CAP_AFE. On an Orange Pi RV2 (SpacemiT K1) this causes RX overruns
on the Bluetooth UART and a failed Bluetooth setup (10 of 36 boots).
Patch 3 adds the capability.

Patches 1 and 2 are fixes that patch 3 depends on, found by the Sashiko
AI review of v2 and v3:

- Patch 2 (new in v3) leaves UART_MCR_AFE clear when RTS or CTS is a
  GPIO, because hardware auto-CTS on an unused native CTS pin can stop
  the transmitter.
- Patch 1 (new in v4) makes the DesignWare driver set UPSTAT_AUTOCTS
  only when UART_MCR_AFE is set. Before, it set the flag for every
  CRTSCTS request, so with AFE off the serial core skipped software CTS
  flow control too. That already affects DesignWare ports without
  UART_CAP_AFE, and patch 2 would extend it to DesignWare ports with GPIO
  modem lines.

Both were found by reading the code and were build-tested only.

Other users of UPSTAT_AUTOCTS/UPSTAT_AUTORTS and UART_MCR_AFE in
drivers/tty/serial/8250/ were checked. 8250_omap, 8250_mxpcie and
8250_bcm2835aux manage the flags together with their own flow control
setup. 8250_lpss and the sunxi variant of 8250_dw go through
dw8250_do_set_termios() and are covered by patch 1. 8250_bcm7271 sets
UPSTAT_AUTOCTS when UART_MCR_AFE is set but never clears it; this series
does not change that.

Question for reviewers: patch 2 also turns AFE off when only RTS is a
GPIO and CTS is the native pin (e.g. uart2 of rk3399-puma-haikou has
rts-gpios only). CTS is then handled in software through the modem
status interrupt instead of by hardware auto-CTS. Keeping AFE in that
case would only need the CTS check, as auto-RTS would then drive only
the unused native RTS pin. I followed omap_8250_set_termios(), which
checks both lines, but can switch to a CTS-only check if that is
preferred.

Changes in v4:
- New patch 1: set UPSTAT_AUTOCTS in dw8250_do_set_termios() only when
  UART_MCR_AFE is set (reported by the Sashiko AI review of v3).
- Patch 2: changelog notes the dependency on patch 1 and the RTS-only
  case; code unchanged.
- Patch 3: unchanged.

Changes in v3:
- New patch (now 2): do not set UART_MCR_AFE when RTS or CTS is a GPIO
  (reported by the Sashiko AI review of v2).
- XScale patch: changelog notes that GPIO-based RTS/CTS ports are not
  affected; code unchanged. Rebased on current tty-next.

Changes in v2:
- Also set UART_CAP_AFE in the XScale branch of autoconfig_16550a()
  (reported by the Sashiko AI review of v1).

v3: https://lore.kernel.org/r/20261219192433.98708-1-varadi@v-m.hu
v2: https://lore.kernel.org/r/20261214133342.69714-1-varadi@v-m.hu
v1: https://lore.kernel.org/r/20261214095959.40902-1-varadi@v-m.hu

The series was prepared with the help of an AI coding assistant
(Claude, Anthropic); the submitter reviewed the result.

Imre Váradi (3):
  serial: 8250_dw: set UPSTAT_AUTOCTS only when auto flow control is on
  serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs
  serial: 8250: enable auto flow control for XScale UARTs

 drivers/tty/serial/8250/8250_dwlib.c | 17 ++++++++++++++---
 drivers/tty/serial/8250/8250_port.c  | 16 +++++++++++++---
 2 files changed, 27 insertions(+), 6 deletions(-)


base-commit: c8b3ebc879ac946457c9c316eec02c249f79c07d
-- 
2.47.3

