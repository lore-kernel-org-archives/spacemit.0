Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553414;
	b=4mq9NFW094Yv+bMLLYkmfi9ov2D6YeRtIMIcBnS8h4IREJSbIJVTcAjZaYXFr4Fw+M6I
	 vrdHb+C7OuHXzsG1AGTv992oHHs/LG+jTdp8Cy6Cn4Q8Tf9oETWExqxwZ7jBpXx1UJ7E3
	 3uWhy6g1QWccGBnNpEnoUou3d3Ao27nBYiyvsvmkGlAKdkrUsi3AxLo4Y04W/MWBIuWk8
	 0ES+lVV/lukJ6z4JKAlDQSxw61/TaasmLrheUSM1PnBsInWyt0DYq9jGRp28mBNbvqc90
	 sl1CjM3/C7YN2ASf945YrQVV1RSZjM2uG1SDceS1QZ7L+7VTf0cpmKBHqAkykDzp3xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
	b=x1p0BQWj/rX8q+zE2nKmE8bOXwP22mwJiHCLXh3wU68Apc42m7sQ9nvHDozTZ39TjaIo
	 F9zighOKnt2jPT63GV2blbLxkOZBzWozplUeHmaZEgNOSNllZxYxRc/8Ci1REJye0JDXG
	 e4Nvdpyc+qgs+sRPqwU+qi1VehYPT91yeJFW49d5lDLQ2Kwo0tOTZVGNeatVKgO8DmiOz
	 pAHNhNgYyoP8/9+SzIY5s801mmnH/BKzvfEn0qkkwvC9CuUVW3d1w/qe8/orf6PmI2c+X
	 mj9Iwx5OkjvHRvUSF6eekPBlixNIDr4HaLjWLuxK11vAC1Sv2vZ3tIIlroOIdDm0eVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejLyI7Vx;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DC9606A682
	for <spacemit@lists.linux.dev>; Tue, 29 Dec 2026 14:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DC9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejLyI7Vx
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b8fcc245baso55917177b3.0
        for <spacemit@lists.linux.dev>; Tue, 29 Dec 2026 06:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553413; x=1799158213; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=ejLyI7VxCFKl82hPsc+VBRAiADscyYrpgcaN3u15nbxD5jybMRbrqCnKPSzFzgh8wM
         w01tO4vqexAIT6XPOvyW8TyWckXX8cPziTk2Boh1ITYgmglGMkEwu+LDdpOoPpijdQGC
         w7OuU55tHtQ/Hj4DKvvVfzqEYvsy3vLr+4H92b5zMslR6CB28t4qBjBYTpAWDabe/pjW
         4s5RoOsSIFhbjoJxC+qc/j/rGX8DnYDxOeBcXBDRabKmcRSlTLujuzUFmxR54L0ehhti
         u/pwUCUCWgLvMlRiYg7oVdLpoDzyQvYPW8ssP0qgRZ5iODtti508bMVVfDhBgUoegEad
         TOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553413; x=1799158213;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=TQAN08XBJu10pc05/Mm6sWOy9gnO4PqQSXj36gQ7kMotr2m1mNq6KgevgSzExKFBEX
         Imtb26ISz5e4dDB6tiOZQ8Jy9oxkJexbVU+SHbpQipYTAYUC13lI+ZeP6flL31qg8eST
         HWq3NFjtO5VAH16VqRPbf/E0uU9o8Jb73OW1PNNZAAAlFlWj6TiRlR3HfP/mUEByi6j9
         dk5Uswl/JdYwxXXaAjOPesmBiwLtoC3YhxB/BCMOSq25Ew9SHogC2QJCeFNvO2s4gUSH
         vphRHC1okyuetkIp298J4sGqCK1ZVp0NKO7AUt7DP6CN47mVchVMYTMxY70vs1cCNbsx
         I4tw==
X-Forwarded-Encrypted: i=1; AL+hErE04qGh0ohXK5IPaNsN01bSCr07+JT8edq65SVxbYduS38eVmjg/kP3DYmL8iqm7wZUrSRuq0qwew==@lists.linux.dev
X-Gm-Message-State: AB4q+uHTp4PMvL3Wc1Vo5fS+mKJbp4KC20Vi0LDvoXBkT+NSfs8qwYaM
	Gypsi8Syp7ZmVwKz0S88rcOLR1r75pne3Os0jZMAfi8JKzqv5RWw1Y2L
X-Gm-Gg: AZFdTZeGIbpZi5LGxeml3nNFjdZYclGxfL3q5OHDw4i6/YembmMbCYOm55Jr96jgtUM
	42RG+ALrSaUq1978xyZlCFWY+HjuvuQfiswGEErClexQ99BU8SH/C8iazhGZwTU1nigzS4Ee45x
	lRf+vWXsPu3DuXBCD+LOqqxeLpmmr9G5OfUs1ry1PyOtU9OGlCISN5OSm2UQgudwlTqS8c7Dnf+
	bvWcgrO0gBk0Z5EJ50nbJbSSg0kOrElqHgRcckSNIuOmTtgGM5n197WAJXiYbmzAHOayWyS04Vo
	wW/r0/kLGIJax0R39kj36vxjMJ38oo1L4KwiP9YoWH/o6JXSI3xwiScEl7Q5PGqtWYvDXlC59XD
	j7Se2a0TrSmE3feUUlrUOP3uadbOqhk2Dxc4thWrxPRxb5FGMV9oBcc/BD4PW4sbRLRAl0CYg0/
	POz2kvMaeooKQCXkfsXwtWRHVdB0m2NFbD1UKL5OGhOU/tncUmZ0msk5aYBMuLe3y1DwUwcU1oR
	cxcJzg5iY7XA4Ner9Nq/TyzsBe4C7CEWk0hFu2wqMI45uy6QEaFVV4ki5rI9HruiNHYw/WPiRYa
	awnNraolstIKh2D3k/40sgNNmdl8JpouuTuXgp10X8NM3x0=
X-Received: by 2002:a05:690c:c609:b0:8b8:e833:e7 with SMTP id 00721157ae682-8b9192c0915mr48460987b3.53.1798553412430;
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm132383247b3.2.2026.12.29.06.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Date: Tue, 29 Dec 2026 09:10:05 -0500
Message-ID: <c42dd16fe1474f772a31a04c5e86203d.docular.xu@gmail.com>
From: Guodong Xu <docular.xu@gmail.com>
To: Cody Kang <codykang.hk@gmail.com>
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
 Icenowy Zheng <uwu@icenowy.me>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
 James Morris <jmorris@namei.org>, dri-devel@lists.freedesktop.org,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 12/16] MAINTAINERS: add SpacemiT K3 display driver entry
In-Reply-To: <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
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

Hi Cody,

On Sun, 29 Nov 2026 20:32:24 +0800, Cody Kang via B4 Relay wrote:
> Cover the Saturn DPU, the Innosilicon DP/eDP controller, the DP PHY and
> their bindings.
>
> Signed-off-by: Cody Kang <codykang@vsit.ai>

Acked-by: Guodong Xu <docular.xu@gmail.com>

Guodong
