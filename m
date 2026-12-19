Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708279;
	b=ZXh5W6KNyLeCz0+d5ehriJWsWkl/5XE8DW2pn2MO9E8PDUxnJ3LD1kTZgXEGYZuK4dOg
	 5IKWM7hnaDKpwEtCELIrKnF/eFNrcjA8yMal3sBeHQ8K496xqo5tAB/GX/nOhb08x8ykT
	 CJ7Se98UJpI39qfxCXDilbH76d54pcQZV+oWCrLVQBbazlA/imnefo61GhEX5QnZLyDh8
	 7wvcq/HIn14HdNtBbVZsksD1spu7noZczFHgXu0daD2+6MsMfEazO+I0a2bc1oly53PFT
	 J2avbY3WyPrp3eChZ4cVd+2k9cGf4zC73gVs58h8Og7DcPYuBBixf6ftyulchYmMRKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wsl0BTXmpgV/KNLkTcK8NhA3SYT9NxtCiad4phjcAlY=;
	b=XmTLFCVfxQ6BaXzeLXJmXxgLGvj1241QKk77cT8iz9sRQ70tj715qcmNXhoZpV+kzCG5
	 litQjIqqYdD0W4Ivlhg9M5NzHSmwn14q/LsnTzY8dZmwNLJAoo7JAC++aOXND6TFIE8bu
	 FEydjOGW+Esj9dnVWBT9Hc/CeIe9EITdtiYyvTGhiM7EK547bELP/HMP80V0ioRSYkJn/
	 kvj5nEJQaelUbdqrk71FGxXvvSbN54ziLmn6KN+oodY/Gevcw/X9VsL7Ta+8L4Tzg2ah1
	 McpU6lI4SYsZUIZrGsZ+qUsf6JtdzuZJivf39cPZ4xkDtRI5jo5/X0oIIiIywsFeRPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=l24bLmTm;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCE1606A333
	for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 19:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCE1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=l24bLmTm
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so17979875e9.3
        for <spacemit@lists.linux.dev>; Sat, 19 Dec 2026 11:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797708277; x=1798313077; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wsl0BTXmpgV/KNLkTcK8NhA3SYT9NxtCiad4phjcAlY=;
        b=l24bLmTmzKQzDzP3c1XbEK7aVVUB/ER3qzqIC7UkdCinXQ+rHHhLhrimLefuFyLKoE
         aaT4jQx84TDTMEMcZN74RQLlNW8fMdrPuI5y86kXayqCrE+HtahyEmX9+IiRilqtBefX
         IlkWy8nHoyoXu9jet7BVo7Yn6uqlsb/U57YBuQQonYse0ejMSAVdw4+M3ApFtJc/afQu
         ThUFUj+BVedP9H7bIOnN1QpSZS4odOQN1o+2DNPVHOswqWfxaDCJAvxW1V07jajTVCM0
         JPjNWxTuGpDT2ht2ag3BRWdy901K9pwc77scZovAuPqPnzpXLHAz2QtogtlpcjJAMdOT
         bl2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708277; x=1798313077;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wsl0BTXmpgV/KNLkTcK8NhA3SYT9NxtCiad4phjcAlY=;
        b=jdKCHjbI6GgLhKXqD1jrjhU5zZ6q3aSSr/EesUQq18odvVnOYzSIi2lQVnWkdLORzl
         mCPAE8GwY437LSRe0BhuyWV9feTFDeNt1ABtsgv4q8zbKRtWOXNlZ/+m20Kyep10TZaP
         Y8vWw8qP/ASfwsLz6EPamfceO0R4W137+qnTP3CsggDrvp6PahTmNRgvc+EnFHb2URAk
         HJyk2W0x2i3sVxsTafZpE/yMAdVL92yekwoclAOC+SmW8Wr1qE+4mOlbg9BxAooIMhTz
         gvpp4trtkXXAzXOBv9O1slasqK0xbIF6mdAv7A1zg+JZMG+8z7lYmukTD40sbQaYYwWG
         Jupw==
X-Forwarded-Encrypted: i=1; AL+hErE4msZTGqx0olWJ+U8Y7L/caQmSx9eWh+xTEx94Nabcgpmq+R9TtR8Jazzax8mYN5AlU+BzNDXLTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFjOFc/2LxQIYoQUUlXBTgMkyQ99KYN/UKjraeaBcM0dCY6ip9U
	r/slrQoXwK6bmjvzaxYaDCML47ULh1DXC52k3ILOyYLlwkp9t7ythcuPZ3PvLxgBRXI=
X-Gm-Gg: AZFdTZdf3NF6xjigOL2+cVwLaYRhAPfa8uX2VIRwkOhvA7eOdWOLUnZW5RYUDwKIcNt
	jj6ELJ1aOLFCkz83E1gGPtgS4/y/Wmm96IsIybs6u+ZtfyCo5eCBcy5gVp+iBTXvJprewGPIII3
	omNXN4tVuV8Of+ckyqMkocyjEkLZF1jQJTcBhBBUssKKIyiCPfFjtm2Hu58II3KBK0jt26WyViO
	D7rR5mo/NjY7TsMMkj/oZG0scFZjzfg8FLTRWUD1MYil55zKkrLwsFHiZ4mldT7w5wSb/X8s0wt
	hJeSoUidkSUB9/11U4y/TnbmIEkmmHofWAaC/+VY8bPxeSMxMvmLTtaqbnhJat0kO4xBkCxXZab
	asFg5/nxw51d2LA5p4EKvqFf44vnpsNhIEKLZiOjpsOdTdEQilPHhnTJamN0V2F071jIqIMFN0D
	0zDrWnm+X/+oBZ04wAeNCqD62xJpBmmQkUX1ZsLbD/7vt4XKZHdSCqYUdGOftU6zhTlj4Mwvb7+
	Q1ghbxEyusKJEgP1yL20oZzekiLXqtsSxYIJtYKDTb4siDfZ2FvUlF2YoEyHMIXHry8aXp7bhHk
	5hH90lwEaNhIPG6u8RbL4vveTcVBPRTJqyZbtavVlZobeZkQ8U+kHApel56HfF8gNj6ZVVZUZbg
	4jj539Hp5YX8z4C27/OohYf849dLqIlKHG4VEDA779Tmlm36P
X-Received: by 2002:a05:600c:46ce:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdb28b6f31mr43574495e9.14.1797708276529;
        Sat, 19 Dec 2026 11:24:36 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm3599496f8f.21.2026.12.19.11.24.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 11:24:36 -0800 (PST)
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
Subject: [RFC PATCH v3 0/2] serial: 8250: enable auto flow control for XScale UARTs
Date: Sat, 19 Dec 2026 20:24:31 +0100
Message-ID: <20261219192433.98708-1-varadi@v-m.hu>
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
Patch 2 adds the capability.

Patch 1 is new in v3. The Sashiko AI review of v2 pointed out that
serial8250_set_afe() enables auto flow control even when RTS/CTS are
GPIOs, which can stop the transmitter if the native CTS pin is unused.
This applies to every port with UART_CAP_AFE, not only XScale, so it is
a separate fix that comes first. It was found by reading the code and
was build-tested only.

Changes in v3:
- New patch 1: do not set UART_MCR_AFE when RTS or CTS is a GPIO
  (reported by the Sashiko AI review of v2).
- Patch 2: changelog notes that GPIO-based RTS/CTS ports are not
  affected; code unchanged. Rebased on current tty-next.

Changes in v2:
- Also set UART_CAP_AFE in the XScale branch of autoconfig_16550a()
  (reported by the Sashiko AI review of v1).

v2: https://lore.kernel.org/r/20261214133342.69714-1-varadi@v-m.hu
v1: https://lore.kernel.org/r/20261214095959.40902-1-varadi@v-m.hu

The series was prepared with the help of an AI coding assistant
(Claude, Anthropic); the submitter reviewed the result.

Imre Váradi (2):
  serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs
  serial: 8250: enable auto flow control for XScale UARTs

 drivers/tty/serial/8250/8250_port.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)


base-commit: c8b3ebc879ac946457c9c316eec02c249f79c07d
-- 
2.47.3

