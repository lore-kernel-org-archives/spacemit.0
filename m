Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034303;
	b=OVqO7PxT1bPQbvMdowdtSe/ALZwkYOBFDOwm7y9GfvrBq3gXgur18bwVybxoI2OEWXiC
	 crQ4HKWM/rFQwcRoRzWejCU8tVDh/Xj+HhyTSjjra4mx+gZRgTfaN0Pdk9z7a+DC7yZGz
	 JdPOqruiClNVVrx7vZoI+H+o2zff/m7kMbQ0E/TYF1NvM5niN2inG4cL8WpU/RZnAeVL3
	 8eZVg8yIjunEkEH8iVHRuIHwqrnKth3INL0/ITdTG7yFsdkWYtLzwCatjQqdMH1WwveyS
	 Ia2f8g6nrMb0H3aKyQNac/TNwBBbHyhAAAn4y+Z4UIluO/tbxdEkO5RLqDRX+fz0gxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WqyY7qNK/7ukLuSv+WH8rCzMTPMlC9zQNDEBkJEQfBI=;
	b=4tC4b2GiMhuG76OiHmb4QFhMYqom/Fj7gLzzfu7BD7t1glLDUWieKpGusvnQt+W80J7p
	 TycPsGqTE/FweKMpAzhK42Dk9oUjSV8UVl/x6y8fgC1oeFebePXBd/s16SXNLhMrBMEjg
	 AxdznOHBE6OBeh6Ts98cKXTH+Fzh8TUSeM/RyE0ck00t2CZgu7bxYufgsOD4kfE4Mxozw
	 yJIy+6XX8YSzIUOH1qkGjbbaPhUgLxVWmWiyUjRo5zLA9+0AIJSBveW2Ug4pnkE1kGVon
	 3OKI9NSljDlYUlNdqQB5PSc6WP0FnZ3Oe0GAppixUSmQ7tHV3PenqJ4hxLaVRZTq/6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdd9rUdf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D3E606A320
	for <spacemit@lists.linux.dev>; Mon, 30 Nov 2026 10:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D3E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdd9rUdf
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d6deecef6so105361011cf.2
        for <spacemit@lists.linux.dev>; Mon, 30 Nov 2026 02:25:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796034302; cv=none;
        d=google.com; s=arc-20260327;
        b=lv80SdLZTQ28eVrC1tXIAtJ3u7WVNQEUcKXUF8CGBvBOaCS/CAe1DVUq6+SF1JMiFs
         teLmwBMwrg3kNWSrVtgvoEGBHxV7jYo5P9kHzWg0bV2Ra/4dWhWQcGFltFgh+MRt0xz5
         WCiB4d30llR0fqFLc4s4BtMGVSZw6GNH9rAFsjOLhPc8mX63TkgyY8BS2yGozo1GP8Cz
         8QR1IwEhHuGjoQH+E1ZlDbPxzsucg429z41OfbZzV936lS+0qzpIev0HzKGq67yVEzYp
         HG7tiRd8fpP+yRhV57cMzEB07kqU7BwjSo7ZcFXFKcBYiefaC/IK2OB1EqgZVzDzqEdt
         RYEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WqyY7qNK/7ukLuSv+WH8rCzMTPMlC9zQNDEBkJEQfBI=;
        fh=ARV0D6rBuCEOwaFo9vupXUu5qDS42lGmjoHShmPbCK0=;
        b=A21vcxny/B0xT/Uok6bc43lIS/osgx5qaPdkCH2F0ZXOUle08cJcjhMFxB78LSLh0U
         j/RjHHg9WspBB1m1l1ltIFK3GoWgGthUQzSaxQF0hfHuKGK0B43Q1EKuTThM2GekrfPy
         ghCwnvo8ZEmD/UL5PutYZ7oqnmtpNjdCsAxb2KqYTr5VKrN2c4tY6Gd2WpJLPvI/j91l
         cjNLnzAMQzlcEK85Q3NxvXZE1qklFIKUeJcQJNG0QlVyxe4uvAWFIg5Ew0+otmbYQJg/
         01UjGHliYa8QGlKND8QQDgbj1CNUZgR70Zbv6JEcFvKfUEPWqRJhI3rtqRb/7cZzMx2S
         qYsw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034302; x=1796639102; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WqyY7qNK/7ukLuSv+WH8rCzMTPMlC9zQNDEBkJEQfBI=;
        b=vdd9rUdfknRRmJaV31oIm0OQAsmL39wyHn4pP5vGDWxinlKvmGazq7fDSyg7EEkN/a
         tjbhT6RV2c1cSpWX39s7I3r8R6ozjHGfD+92urDwLsNVoaOu1BWEgUxPOSQMXvh7/quT
         K3pyzWP1EfXr6Yz8FdobFcrmCkmXUCYryhqqAHhyFSh1aggyOAMJfsKWkkcPJHJAOoWv
         5EoA0Kd9XtXnGZpM6j9G7M0yIeH8vPrKjSD8e0VbpkzoASv8SoiyT3P23YQYreY0B063
         LoD7GYEQjT7u6Km+i7GEl7obBzON9/3El4J0aJqeYrOHfeCVbY3+camv7RNv22+SRmdO
         KbRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034302; x=1796639102;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WqyY7qNK/7ukLuSv+WH8rCzMTPMlC9zQNDEBkJEQfBI=;
        b=bMHI/0Yn9sGXRWXgAmxuG2b0ZXLBRuFGBTFGHe5dlWvX2cpXqMXntmi+mCqEFJPS1U
         o5Y+WaTNvuIB0BWFw3ZYgchSIhf5ulvI0OXbk6gG6yq7WVCc4WcIVCtnTsuwT5wgPJu4
         RnmaUUJ4A817qTCdPnmEOF1u5/DEEFY88TRZpMUvr6VcC/W5ocixQjvVAg80cAoTDlEq
         brp6xQ7yg92ijgSR0BkDNAP3Rd2JbuXEmqpekLCfVWDFdiYffVfT9rLpR8z/coi5ECGY
         sUPI8ifvRRa4J9j/lu4UGJSYelXwsn4cCHRfGlupL72Tu2e/N6w9hVL4n7QR4iEkpLYh
         ctjQ==
X-Forwarded-Encrypted: i=1; AL+hErFLQ4kdqqmfcewexpTUJQoofULnPMg2itInfzS5vGr+XbnlqKdIRthOJy6J7ynt40AlF9B3NVCbWA==@lists.linux.dev
X-Gm-Message-State: APuU4Z81VeTMh/FpyGSbrPqd2ZR+N037vV0zIftkD/RdsS2cny1ZaR0O
	uQUIRXyz+XWKdDAAOhifFELNlZc5BA98tfRSNI/R2/ziQ7yrbiol0BhXUCtmfQBzOrVcHBiTAwj
	xWUUpAVzeNu7wXRIvhKYd1+eh9VwElIjwV6nY
X-Gm-Gg: AZFdTZfZjkx67OTimn3GSEtFQTUGFs/F+Uv3aqSo7ZUzgqWsWR7e4L0gu7hzIiC5tEV
	diDUD4o6f0fwyjYoIyNjUdv/n0a7BKOsZNyCsg610Ccrl5Jdf5U5g5y1HHIxrR86CLFTs8SSDoO
	od+YNYm1kTmWBkPPVDlP98AYIhMB7qPIslWAlwKjF37ycgslbfC7QlZEGtzHW6zMdkl3GykUI5Z
	e2yAe5WHg7ELKcnh86VlIiMtZZfoJq2a/B2XD0HF06rXhL9xnNjrDpAXe/6eMEgFSSSpV1pzbKz
	4d2z8x7EvfCqNR7qPSBiStewPUQEJEyGe/OcOaT3g02D2Ak6wJODKL75GWkL+o78LINyPlzjriL
	YV0Y1eU6O5aYDfyzTZPn+yFuzBlrx0QKp/qRWlVA6pS+nHyooPhIqxvnkn2zQz98RuxWdMVIgwu
	5N5ooqZi9dhyExAXYBHJY=
X-Received: by 2002:ac8:5d0e:0:b0:533:972d:ff91 with SMTP id
 d75a77b69052e-55d76a17705mr611549751cf.26.1796034302036; Mon, 30 Nov 2026
 02:25:02 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAGEQorPo=UkuF-o5+c7exvXzaj4uudM_f7ek_6GnSumMyYngdA@mail.gmail.com>
 <1f0150e7-4f59-4b51-9641-774b403e8859@gmail.com>
In-Reply-To: <1f0150e7-4f59-4b51-9641-774b403e8859@gmail.com>
From: Zhi Long <longzhi@gmail.com>
Date: Mon, 30 Nov 2026 18:24:51 +0800
X-Gm-Features: Aa3M54qt5oylasLaZ-DrOEyLGXXL6L8uN0x_W9AnGVNQLkMqD-mFq_tAxeB9xgc
Message-ID: <CAGEQorOGhEMBjjaBWnwbAHHxuYp2KHr02zD1MixHCWGnxcXMXw@mail.gmail.com>
Subject: Re: drm/spacemit: K1 DPU and the K3 display series
To: Cody Kang <codykang.hk@gmail.com>
Cc: dri-devel@lists.freedesktop.org, spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Cody,

Thank you for the answers.

A short update: since my first mail, the panel works on the board with
my local K1 driver. Touch input does not work yet.

Because other people already work on the K1 display with SpacemiT, I
will not send my driver upstream. I will keep it as a local patch until
their series is on the list. If they want test results from a device
with a small MIPI DSI panel (320x480), I can give them.

Thank you,
Long Zhi
