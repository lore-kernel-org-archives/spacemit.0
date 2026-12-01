Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124816;
	b=yGeM6Pfk+G7na3iMgkmpe3geA6Jrg4wxxVYdn0uvw0DWYGjO1pHIaAX/nXkaqdTH1wDe
	 dQi8mb39LD+1Ka79HTmkjNrKwWTQV9i7iFfzpbMlAWyCPmrMu0pXMaeEnnEmnhFwpcWvJ
	 H/UNux/wvF35e7cBRf2AXzlPx9FWlfCPLLkz513KD502jTfY/vOR1ZigOXh2KVGEFxxQG
	 a7QIZpVh1miVZywVphd3UL8cbptXsN8F8Usx6HcSZMr2zdOsIvV/h60h5+zbX/mJE25e8
	 mkUbBiF69iHJJ5b8L7c3miTaGpArZpmk6O1WdHQ7MBd7KZrqc99OkSiZ2werZJa1RAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
	b=eCPEb0SeBzSvO1sP5N3wcMsn55+TDHrFVW3jsB3lvnddtw3opqtivui3PyQgRoatFy25
	 UdpHx0Kth7GnyKwP6vHL/XEIW0XEb8FVdLHn8LRSV0Kh87qe7pCoUKmgG/4uAxFQUwwOd
	 6cc/srnSqL/NMR9EPy0qQ2/oIaHbXxn7RLDZf/Nc0X1EdBvVvIMcsa7vnX8288lV295LC
	 59SFfHLeLgxS1oxyf5VgSmfIY/a84uWuOB1MtFDF/5erhRMAyco9fnswy5HhwdtU5jEvr
	 qHdIh+H/Ju6dlRu0nHuyE+zNkX5A1x4scmLNwlZHdCDXh4rzvwYEQszagU9DX9Dngag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrVCUET+;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FA0606A327
	for <spacemit@lists.linux.dev>; Tue,  1 Dec 2026 11:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0FA0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrVCUET+
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so4089057eec.1
        for <spacemit@lists.linux.dev>; Tue, 01 Dec 2026 03:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124815; x=1796729615; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=WrVCUET+mrpno21xcS2RI1tsvPCUEWgaKquyVJoI0EM+Lf8ZUFYxiQPZdqHlDHzWuC
         mvCYF5QxPU9AaY3MOeuHuKDPIv6Ui1AmDTe1nNLT71mdrNQPOh/N14OVp3GaWE/qMi3P
         GdNQxlPkfE8dt4Rei177jheatL5Wos9FsMA0fiKdYi0+iabi/rn2l28RaEoA0lCvzKjj
         WoWW3NzrYqW3ypx8Rqa/pgie8EQKwF7hnrisoF1TwLREEFz+rhoUagGB90Wwjx+T/qhQ
         mpg6ZK5oL5Idrw03QQlvlTY3u9XRQpzs/4EC7iy9mp1whdhkRykS9nx5JvDQ7GH5JEom
         Brjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124815; x=1796729615;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=FI7RTq8uM7Z1taa87enMm1jRyxhFF975SwILy7T8f80CD3iZVVLVy2oYZhMELi5s8N
         GFSwr017R4H/Vmfd4nyBqT+rPnytJ0hyWZCPT2ApiWfGwRs++L8kRaJZUXlIp8LWBO2t
         THqMQxcPa5EYxLosWAmJKnbmI5j1KTkdlmrBsGd9Pv3TcRXF9/yLxUARGM/QX+Gi5fhU
         vJYPNKnvVSpPZ+BeUneuJqAmVao+CN1ws7Bq78yIwaZGbtAeRWY5NC/m0B0oQwiXqYmx
         MYwpQiyumJRHAQDuNvbgAmbPkQdmtBZTqI6bEoeazagxmWRBnEbzIRtJ1T0U85KHLBlG
         aUjQ==
X-Forwarded-Encrypted: i=1; AL+hErGt7DBTsZLNAEmdb3/44mylNQUd5kK4elBotCB2cDTrCvWD3wwv4BXV0BPYDtyN6z1PBZfsU9UYKw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+iLuBJ7hNgoJQQaVP4tnBFwHzGjR7buh0124aKJATu37FDmXNp
	icS8Kz0G4ixM4oRg825LGu68Qxegagt9J5GQSTK3+91c8cygBfAeo6sa
X-Gm-Gg: AZFdTZdBL9BBWf4rJNOKeLR/PO/g6m49N3zTS5Ighf2c45Hj5BQoFfAW33QqY6FU+zl
	vsS0E4SR5jzox5gqf8J9YcGQIIEMdLOJLcyT1sj9Hqz0Qzpe3DoTBGx+fIrKbPxnaSMZnL6oTzi
	gwTDpZVi0uK4lkNyyvdr3eopD3IBDkHeAVVq/ZYir/WLtpx8YbT4968KXfsNSYD59u2P6awf3Hz
	OUoj5RHcRPdkPzxP3FJAE/OOzSn8NUtAoSF6obIZ9mJsyCCQgsd24k6ZlbgeQoMXPbCmazqjO/J
	j9ymW1RhKucKjhRotb6+zcl4s8E8VoZPeAQt9K+JarWJHOtNLdhWfj0hkkxBQjCL/GsF5kpPsiF
	uKnGtHQTejUh4Ahl7/+evTMWsKoKyAVGkhRYFWe68ua1646g4ffKROaCUNcBJ2A1Wcxvu8TR8Mo
	jGgFsHPFLpYbtPivYwlSlbKSar1+RPLixELj3AaF8DI3XKJu0eZieCAYlSXUcUWKFzsd8tsSobV
	v0p4tn+iXVpaUVIDpeFf62g7EDMcQb6LJLgrGWrbwYYN6EzT6aGxogBoar1pH1esdp5UAoHtRGd
	rW1BVUBLop8mTj2b0cCEsBUByUe2TkVLU592L7/N
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr35176350c88.40.1796124814599;
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm94590564c88.13.2026.12.01.03.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Date: Tue, 01 Dec 2026 19:33:30 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Encrow Thorne <encrow.thorne@linux.spacemit.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
Message-ID: <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
In-Reply-To: <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Encrow,

On Tue, 01 Dec 2026 09:36:25 +0800, Encrow Thorne wrote:
[...]
> Thanks for v4. I tested the series based on v7.4-rc1 on a K3 CoM260 IFX
> with external DisplayPort monitors.
>
> Normal modesetting and page flipping with modetest work at both
> 1920x1080@60Hz and 3840x2160@60Hz.

Thanks for testing v4. v7.4-rc1 works as a base, although the series
is made on drm-misc-next and applies there directly.

> However, I found a recovery issue with the ViewSonic VX2762-4K-MHDU.
> After disabling the output and allowing the monitor to enter standby,
> the first modetest invocation fails to restore the picture. Terminating
> it and running the same command again succeeds.
[...]
> Could you take a look at handling this transient HPD loss in the
> standby recovery path?

I tried your reproducer on the two monitors I have and cannot
reproduce it. I would be happy to talk with you off the list, to get
your logs and to send you a fix to test.

Cody
