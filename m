Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797858614;
	b=RvG/Fzix8FzxFjJvnNYka0WEiEZNcsj3e1tDEkeBtc8g/3LTPaRqD6gwbqbnknG5l2D1
	 qo26N2rciQUXQSU1z+dcNNZLASnT9UDa0EEbeeTNebXbiX+qnJSw43+iWUkyTldeyX+ht
	 mjtdyWObYRdDPdDzg8vuSR52s+N/AcPw+LzQFkwwX/wj3M7VPzNICTV7Z2wkptGeBQnAH
	 sMIfHglBqA5r8+ObrYIE7bYofT9oEahyKjijaoitM7HXbqyEyJ2yXyl+td51MFPSnOZWw
	 mA9bL7gGy/UBB5D1bv1uztr9WaYSGQVybmrzZlm4XZ3OtOMglDLtumx4aPcTT9HxKLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
	b=PP9ULC2xXG5Us9o9QEtry+NNQEVS0Hrdmb6ZYoXKOB50i/MbB279HYE3dynSOVExsrfH
	 ZKuRFSvlPk3HrvvI/ZkH1ZXGAJpQsw1Ar3hqnvFFfz58pdjttXndjR6E/bEMFt9IRe8l5
	 kQe3dxA564C3CDhK12wskghIvmsJw08jvvRF5NugzeQReyqdSZ/IQZ4P0UjMif54qIAjJ
	 CoEjIe15a2QfXaTWnEQuY0hDGUMS+2ZgA/ra8RhiGK+AeZdXT3MCIWYZ1MrOYI51Jw3gO
	 IemmL204dS9kQOKhTvHAvxVDTRPq1cjqnLSQJeytLIZslHxVqaFnwh+I0vHRWmDAFGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEIZKZ+u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1D2606A68A
	for <spacemit@lists.linux.dev>; Mon, 21 Dec 2026 13:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1D2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEIZKZ+u
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b049886bb1so32244911fa.2
        for <spacemit@lists.linux.dev>; Mon, 21 Dec 2026 05:10:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797858612; cv=none;
        d=google.com; s=arc-20260327;
        b=g8ZUxKbDy5t0rCl8CnMgVYcCkltIybPIMrME3P/qxvGfuv5WclW+Ebjuuh1qpDW0YI
         o86ZPXvTXD2UZtwdNkdGqvhMbEFru9QqQpDVJaaj9G0gacM12Qo165+91xA2/NtXuhgg
         C6w+SsZtqtKUrUSa6grHmwEquvDsnTtlRRMjYWsack/AMoBh1P+SBJvbT5ubFNp8Ai9E
         MGyPgCdcHF9/1WFzw4P3Kg+Hx6zHKQWt04HZLLB82M7BlnZDv5Dkt2aeTvD9HH6cF7uz
         X7Qra4plhy3i/qvFF0gb9C1/EoD9b2KOdm4lUnBweLrvxi0bvnfhjm3Szh5xwVatayk8
         77OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        fh=KIPV/NMS+zNwCaHL7mTJrnbyqEznP5lCsdBv6gEWtP8=;
        b=aZr/XuTzwR2HAsTrdFaXermv1Hzbtl7jCi6OPxnUUctEjxc8iyNA5mv8rJIzezGVl6
         YlQrCFgWIsZ+bKrbikgdixQHxUBtm1MTdZvI5HLe7aXFDfXf4KhAITVMbDzLTrxBleUJ
         GirZHiuKMGL7FJ/NBgxvhfqrsYofLB/55HJSy7rlUMfLOnrXjIuf60oDZhfiZIyV+0yn
         lUFcFkyB5+7GI0f/o2fXupX/FwyRPfLcO9PkDZxTlQGuw/eW2NSYrO8TED+MLSGwf7uY
         IY3RA+1AcPxD2XrT9T7lrgnQzjX46Y0U//NBE5yq0G34rhrGzPNR9WOfbsc9AiPzeIMG
         3BHg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797858612; x=1798463412; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        b=qEIZKZ+ujBNTzvxlYS3AvljHb9yeyAvIfcgoWE5kRtH1W1pFL9MZL/FeyiQ4gMk27A
         BTkWdu18pHyBwB4hELh/njJiX5Ol6vFWp7EJ2vVnO/w3a4yH0nECtzAsT55YhbdhIKBJ
         6UMY5OVrFc61KDq+wLNC5A764n5F6c0U8zp+tSEEQhrLHPKqd/9mF3pQrEMegqujwvJ7
         eCBTmsE5Dyw70rA7aVCW0vdK9c7tBfbX7JEFiUvduV4jhQqOCVA4Af5w7DmwKkgfjlGB
         a9RYsWh7/3Dc1Ew/wtSIm+WOiwOHFzTAVSJ0a4HASlG/CXaSnUSH9DTVYS59a84jY/H2
         Qg9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858612; x=1798463412;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cw7mkq1Vb44y0+IhN773U3mMTvML/h0yVN3M0Q7H7uk=;
        b=YLppBO+UPMMbLVMgknS/k6x6meXC97QMN4ZgcHnfK+0LtGMPA3Wq650U7DzHqabSMy
         PQ1PANkMXZZo+e9bktdXoQG+uCLr/CqfD4wEJKx9wsVY5UUVzjhi9T7WyZCbWMs6AnEl
         VhblSGo2c9gL/gM4wlPWGFLlq0z+5dE3Hj2YgLUE1G6GhpnjuARt5YhPeMkS+pGzmNVd
         ZAkbdLn43CP5dAW1hh08ObgkYwUS8iHHfWkonDSM5MOw229eumDPnw4MfO+/qOJzVyf2
         lyZqhtF1JW1U1Zon/nFUWehMQ4mUw9Jh5dQJjf4YAj6VIJriHGtueH/RlUoaMYOAYNNR
         OKFg==
X-Forwarded-Encrypted: i=1; AL+hErEf5OqE9P+9UnOCe/chmoBMgYiD6wvPrbqyUiI/twUzjnrBkEZxQKWykD+1HGX7n7gBbk9UJ35WJA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKukjVWngRUO51GYygT04h2aicQRgN5g0sZDA06mc3hFqBTpAi
	5qQaIm9aM9S42JX0wO19hqqxBkUaPcJK+EIIV6hBpT3fvStnbOxLXIJlen0YImf4BYQWkAEdknJ
	WzKFCC0mKMhjcHsJtBODe/va2XvHN044=
X-Gm-Gg: AZFdTZdKzmCwrpKpNBGrUMQvkods3ScVsFoqnbINzilnLJRMc1DQfHpgPh2f+NIqrsx
	WochTizo+iim0jKsSfUXubD8MEeCmgNE3Bc/nmtVgTYkyJlkghVNHzKqtihSoUthe49xZMPhEEe
	aa6RCfteGzTjxqamegMD/rNPlqL4NB0qk4kD3mJtJmBtqw5FBop9cPlw18tYkcMdyZvfIfm6VDn
	s9SUoTdYemoZT29g/qRKRkp8Dl62C8h+U1N2OmZIwyskTa5ZgF1C7GqyKh8fdCkh3CE9eUJkeMx
	YP1lHoZyULbkfaXnQ7W/mZdzE9xIm8y14AzCbh8r7pnbXTkU+4aV1ViamFtmAXCIvt1SfAEOxmy
	QeMnQMm7mPqS6oF91FpsI5g0PRGJoSgeEA/krAf8GFJGCPengwhtOCOXvoALxHvb/W97B8jgoiS
	/k3vy3FLFDuMeoILmt
X-Received: by 2002:a05:6512:1092:b0:5c3:9b39:cb4e with SMTP id
 2adb3069b0e04-5c580a3b490mr1467797e87.24.1797858611640; Mon, 21 Dec 2026
 05:10:11 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com> <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
In-Reply-To: <20261221-fluffy-lilac-mantis-12720e-mkl@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Mon, 21 Dec 2026 21:09:34 +0800
X-Gm-Features: Aa3M54ppuikHO6ofLafagLzQLx9SbJ_25ckVsZYNXOu2-q3VXj4np9rwJuxi9r4
Message-ID: <CAAYdFTd-u3nDQ6nTn7qD8T=NctZcJ0uSD7zHgDQYCWwua4XoDQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] Add CAN support for SpacemiT K3
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
	Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"

Hi Marc,

> When the CAN controller is not in loopback mode and connected to a bus,
> you should get first an error warning and then a error passive IRQ. What
> show the error counters when you start sending CAN frames?

Both error counters stayed at zero, and INT1 never triggered in my
previous test. However, I noticed that I hadn't configured pinctrl
to mux the CAN pins to the controller, so I muxed GPIO45 to
CAN0_RXD while leaving CAN0_TXD unmuxed and tried again.

Without an external CAN bus, I was able to trigger bit errors.
The TX error counter increased and INT1 fired.

> Maybe the busoff and error interrupts are wired to INT1.

You're right! I tested BOFF_MSK, ERR_MSK and TWRN_MSK individually.
Each triggered INT1, while INT0 remained quiet.

I then registered flexcan_irq() for INT1 as well. At 50 kbit/s,
I saw the TEC reach 96 and then 128, followed by bus-off. The
driver correctly reported all three state transitions. I also
reproduced them at 500 kbit/s.

I'm planning to add support for this two-IRQ layout in v3. Would
a new quirk similar to FLEXCAN_QUIRK_NR_IRQ_3 make sense here,
or would you prefer a different approach?

Thanks,
Peng Shun
