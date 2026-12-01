Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124389;
	b=apCFX+Jb8Vjqq/YAXnN6xL+/a7YjQBchk/3k6KvRfEduoDvbjHGuMNZdnlOC+/glk1lF
	 kDXQ3dCv0J/MzNjJYNa2Hj/P2HkAcdMFNcSqnm+x44LAfpJx6rIBjndaQgyhZnrDvbHi3
	 S4WLlx7io6LowgwY5ZRPiKWU58n2jgI9lXftqMkfzwGQMwSZyJ3ljJ5FuaXArvuhOeUk9
	 9zDpCRt8sM/lAo0EcDHD/M7mxiZvObJS1NeITJ5geYURv79fcFhOjJZC/D8rFnfVb2DIm
	 QittKDNxQW2+DILMpmpK392N+N80pLGiW/p7TTd0C4PdHNlB4y8IZaFqeE5uQMUkEeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
	b=wLAwxXtWe1TmfSzzhtmQ5iTGwcFiTiH2k1kCm/SDW3KK7hdZ4JYYye5Et5uX2xF8fj5s
	 0FYTcpIPogxCwlZifs7nt8pzlW/xVo+khkisr/4roX85MqcpXs22SXQ3fB0aYK0k8eG3F
	 XmFdIQMUsrEJozx5FfZUIqqqxStVx9dl98ymAm50V/pIG29MzorvfWAzgkj7LSEfJJzGk
	 Zo831QPhJCl3nLoC8o4QXSSEqXyLLUK2x3gTvEQ/Y57NneCXsGTuiuSOfte/4M72s7DJ7
	 aVvIDoKCb8csDoJLGzGqWnQJccPReuWLsSiLLF2qhmSnAEgDFdRRPetg98CeAePCQZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amdAI+9N;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F7A606A680
	for <spacemit@lists.linux.dev>; Tue,  1 Dec 2026 11:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F7A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amdAI+9N
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-19305bcb6d5so1668219c88.0
        for <spacemit@lists.linux.dev>; Tue, 01 Dec 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124388; x=1796729188; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=amdAI+9NQE4DoXRJgeZ/wD1jtt0oKLwwBP4IQiYqxnC2IOzxvb2KixLOjFRMxgnUpL
         gSQsp/bt7pBP7emUcc7ScyFDTx17I9XzZEz+lrA6sU+mso2plI2Tk94bQXsv8Kg6fqwj
         HJU2q70B+oYSIj1yaf/LLUB9hfs++Y03+24pPvIOwj0WwK8v4M65pINV3fNRjVFlMEs3
         s7xRvGAG5pem7h5Si2WtFwoT0+i4213SUDmhi+alh3cc1tDLR1Q/OFhGCOJuzL/ax/6A
         KWB67A+RgRIb3zMIOCZXpN2DKe3YSXRcfwFDIvrRlPuDLQQUK/sqvCgzijTm2uNHnNNJ
         0cEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124388; x=1796729188;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=zQBb4sxMAwMhpG0gFlJE3Hly82Fvb+7+tmgJsUmezc69B7pJzdMxH2RQ+T6V92Vb8/
         vtHYqaK74mujykRUGbDM19etUx8nOgBOPTDLISzIAEIJhPiHrsSkz3OcXEzc1cSIAvjV
         zBiQS8T4tpjCB2VjEWISoeoQQyZ+maFGW6Qp2j34fhJb6WmUuMXPV3M/ZMKMd2T+/TqA
         uW5Cmzott35BpGBqxwJO1r17SdI6SNfl5aQxV0V2cuJngkrvI4ell22gzlgupyQibi/j
         53xz1YI+8utMc8P4+b3EH39dtek0vtKArjTgjuT5C+iT2V65qfw2wLpgdqCxmivZUtXL
         CLhA==
X-Forwarded-Encrypted: i=1; AL+hErE3ipPZTeuDYi+SqEhNYWFhhfSxDvhAVb5WEyGNG/kUTxUE3SyYh0+yqyWkNfaDGIOTSVLnYNHnFA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8+tXyZGsNMb7kIwQquz4YenZPtvSK+SvgOhsIy/q8DRgBcNGX6
	vRs+Gucc0iQolgsTtQBmlJxYosIuhxU78FCL/pK/2AhUIYZKdJXqCCsy
X-Gm-Gg: AZFdTZcc3gr1zh3G4Gio/0IIdRmRDaMnmaawWFBgn2tsd2d4JuQw8hWKKLdxqdCTn7V
	zRqckwAc9y3WYTioiiLXCb70EA7NG/iN/0LaJobZDNw+oz0j1tY58g57CXhJrtavdP0KN5Glr5d
	n/ruiYG7t+RZtimooFxkrCw7jbszaJGhVNAN4bUE76ntnOJ0YMFNyt4DkBLNtjQlcNGZG5cR6tb
	7fHIQrHRDScIo2KVASZyFbt4TVAQpyZlEdwPWHgS24IHReHyPhQq9Nv5a9Z5kuEwd0B15EaBfyh
	Eywp3xzKs+SchQanAlWz9pMj0vXPIpIka/R25dXoNXE7JsPiKiQDKuQwHPwxYOYlf5uj2wrRb1X
	WFizii+jV7OE5h1ukb33h5Ez+b6U6K4jXdPQRi3/2waec9Zd+h9PC3jWX8UiG9U7r7rdpSoW7BE
	JrdCkAxnmfL3EJs7bQNmb59j2sPDoh1Slrc3Fhlvm9lCnQRSnLIbWy0IkhHb/RB6r1CLZhQBGoE
	z80tIzY/h9kwfpMVERowxK3tnT7XYyhhnUGgO/rOJrlgTSmFVgN6PRm6fxtRNiXWdSPqPW/7wme
	W/5BCWI5xm3cG9tZqY88QPCRKS/nW3/+6l2h0/bq
X-Received: by 2002:a05:7022:7e8c:b0:14d:c53a:f6a0 with SMTP id a92af1059eb24-1b55689eb35mr37611278c88.13.1796124387462;
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm131563263c88.14.2026.12.01.03.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Date: Tue, 01 Dec 2026 19:26:24 +0800
Message-ID: <34e2e32da21148891df762ab186d1042.codykang.hk@gmail.com>
From: Cody Kang <codykang.hk@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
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
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Cody Kang <codykang@vsit.ai>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
In-Reply-To: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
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

Hi all,

On Sun, 29 Nov 2026 20:32:12 +0800, Cody Kang via B4 Relay wrote:
[...]
> Their Tested-by tags were given on v3. Because v4 changes this much, I
> have not carried them over: no patch of v4 has a Tested-by. A retest of
> v4 would be very welcome.

For those who want to test, v4 is available as a git branch:

  https://github.com/OpenHOX/linux/tree/k3-display-v4-test

The branch is drm-misc-next (5ce32a0c94a8) plus:

- the 16 patches of this series, as posted
- the clock patch that Jerome Brunet applied to clk-spacemit (patch 6
  of v3), which the display needs at run time
- three commits that enable the eDP panel of the Pico-ITX, which is
  not inclded in this series.

The test cases I run on the Pico-ITX and the CoM260-IFX, with example
commands and what to expect from each, are here:

  https://gist.github.com/codykang-dev/8289822363ed977d18aa4e7cc1e6f5c3

Cody
