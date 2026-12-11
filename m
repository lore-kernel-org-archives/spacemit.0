Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980224;
	b=bWQ7/0XTMrV2kE7OL+NHugly/qDVBQ8aKBYoBoYdwx42mK+P2yHO5Qjw8sk7LHGCgtlV
	 hd8MQ4GyW46rV3WiSdKWbHW+5lNM8YPHFqtC5bWzsse/pnPfFmDQH+aFVslqCSvjTt7ON
	 HgSFNAiJMTK/UdG3Xp6HfnM/8I7tdGE2xNT/xapOjXmqwvFN41jhklRviVBgz8ScjxGW0
	 yBK4pcooqGbDN4Mt4EQ0bvyHTyHg6Ig9i82CazqCKQ1JX+Ywq0PWXL9bfra4j1IVXuW+J
	 6hGrX6Qa1WUb3Qkr0zj/AGW24il7AdJ4eWxxx4ehvINMZ8OC6HyxOrzSUZlS4OIO5kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
	b=ZiSG8oYnGstS46svQE/UtqJZJrAuOz1QKtXvwn89gXbq0cqcEeSMuCqxtU9hHBOTIk4O
	 6sQrnqDhFRzs0DXkpdRFnfWXnf+TELrzwlnbYfWHZ6SOrxdfTQjiCkD20CC15VlX1/bpU
	 gJ0pdkkUcuHtjDNc5AZKY4MvpkLxog7YQVygomd/ATbzpsIquZptMEWxrpuOoy/Z2bQnV
	 jSTfSbIr8GhYqqY79tURiroAMc90eAkR++eQtkGCPR+mrPQLhKBBjFs2iOU1LzoBfVI+y
	 7Q7McVla5IPT77nd+5Et5C2GEGqwLHIEslx6GCGIH1Fxdjxrb+nwsOcIAtAZkXQvMqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=SICU1Dlc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3A6606A329
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3A6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=SICU1Dlc
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5198302d38so80227166b.0
        for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=RnPilNptvvrWjMZ8jZ7h+HX/gHm0xPEGcBAXgLRfQq8x5kGmjkf+izpuplu3fdJrhU
         VckwdMDa4D137j8CTegL/kP2l7KAIGztsdqPImpK93uRBoS4PuuF6QcUwalwfn+9KRUG
         eLIlO9GxdqE8G3UrGrAZc2/Gd0X7liRAarzqGk+NwuIEvhs89/TsKNzqSHjihPOKpvyt
         /XD2DxcJ7tM9JaZpw1Zcruy3T+A3T9VYmVwb6MITJdgWA++iwN/jneZxBBHCW9UCxd9J
         GFF90MWHPj4479B+GF6YnFpS7mbjU+YIblcrq7kZDsYiPZEVbNFu9P2QxzgDQHFEslNP
         rr0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=EPk1a6mwKGtQExxlKI35/hwO+qBMkBOhZ+a/WQ0H650=;
        b=muldayR3W90RybCiKVqwcS3D5EgaTOiThTAljP9PfKjFPS8dYhaJQvhKCf7484feEg
         zv2DRLkwapRNY/sc7RpVL22mUa3OCrt22XPsLU9P3eAOS8fbfz0NAVmzhy7ziBWq9VFZ
         KHCcBsU7JOWeOvBXcvFYuOJoNI4a0y9dEUcb2asyTr2jZj0pIEbeNaOXExkESNUlFQ1G
         6TXLHYX6Jb9ez5TScVWAz7aJkDKVPHHZQnoJKXPi6yY+Pg4staNIqfkWUgmXBwCunLiu
         +o3eRTokvAguIT9wqAiHD2le7zbnCtJXyih1VRA2EkQVOY0izfR4CWcJKiUlukn0EaZV
         YFiQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=SICU1DlcOUCGVFGPrSLD/H8TR1sTS7GDyDs0frTx5niRSNwb3Or4yKVJvpj5rWelEp
         avlI8gqrUXBmLA03S+MMi5J8nTB6BQ83bJH9cI9nxHnYL8kLjdy/yb7bxGjXv35VVhoP
         zS78nz4wO3RuXiLy+xQYzyOlSSmv+MdBtwKp3t5V+KcyrWskeiNemTxbDABzQ8OTPBiQ
         z4mmgLuCVtMCqOhCX2HwZj+Jd3WXhEMP1ncaPI7wJ3FufkMxjVCcjNNxomBDtHpG6pRB
         KMgyFkHYDJD3zbUBCBf6bB5TPRa0zeUTepFS3JxKGy0xOtOHR7gVFOmgvuHFJVHpUev6
         ltnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=YpaiiIGWmRaVFPtzYoweV59HO9qeZIeBrPQKeER1mayKi4o+C/iL1iLNP5tLTERSIK
         AKRgtHHbdliarTD39QnS28ZI91UEeDgMi+oY8+7rZ7fN8s4FMlBLbT0sWDzqbtJOBOYb
         nz6kC2yDO2ySQXb6oi5NjR+SVjNVxVRg9hp9bn1N+0w4x7mv1Yn/axKxGkUWEls4jlLE
         /UyYVv6mXK12YIRjI+9uGbD4v15T+fWIL+wJ74R4d+r2CykFmBuSQXdNr78Lp53qNTow
         HIMHTXbbnxev54uHMIR3HiBtT9OJXCKC0GJBhylLXZtXnGjgSkBYzsBKXmqE7SbaWLMS
         KOGQ==
X-Forwarded-Encrypted: i=1; AL+hErHSrdU0giNaWC6BzIyZ6EGDtVIy1GRvd341MJjGYkNUxNLFm6JZeuZDicWpQlRPIuXcO4iQBK9YpA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE9oMwvufRg0x5eCFhkSfaQtRQKcSXWjdeatU+rvHqEWyQ4/PSZ
	83ernxNyQVeGAttTxP6YJeLyaiQS1F7x9vVLKXG5JZtZSdIdnM0pgYfe2Tyjgj/wx0YuDgISaaI
	X6KjtxGWrYvltRflkr6aHLY8VwCihGsZ1E00kmJ7/EA==
X-Gm-Gg: AZFdTZfPqmqFZjnmF6plHNDYdvxXsjSSyQAcsYJlvfbvIuWo+GWO1ZHabsI8irwNBpR
	oBggvFm1ScDeUmb/SE4tIuEgx5i3Gli7dR/R3KhyL2ab9PygpfjsFLVwPmbfe0DzAa3tCNwqhs8
	5Va3/E5UnOJ0Cf4y/z3yqkzTCSaioR4VMG3sITjZHy7ljrvPnHFo2mO/EgKoZgoVDOxDolj11Ah
	jssmshS8g0b22UzmzdUajn6tZFpr38aVWzcMafPAarb2YAIZA/Ujf/z0GAagchheRwJDL1ln3bb
	LHNbHBskPGc1zSIMlH1GxrStzeK418SuslIb1QBsZEjXgrcrrvkznhkMuLfVw6/+jxmxzBAyqaO
	1QFDISLmE4OCF56pwLvcOMEx+ifPYoum4JxbSmbMgQjZMPYxoUFi84vCkryV5/fna9ARvyigQS3
	Hptyyi6m7/Q3DFamc=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Fri, Dec 11, 2026 at 12:49=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/10/26 09:42, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the DMA stops before
> > kexec hands its memory to the next kernel. Do it in a helper shared by
> > the platform glue drivers, as none of them but dwmac-sun8i has a
> > .shutdown callback and nothing else on the platform bus stops the
> > controller: received frames otherwise keep landing in buffers the old
> > kernel had posted, until the next kernel probes the device and resets
> > it. Leave the PCI glue drivers alone, as the PCI core clears bus
> > mastering ahead of kexec.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
> >
> > Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> > it detaches the PHY and asserts its reset, while a running DMA is
> > harmless once the power is cut.
> >
> > Hook the helper up in every platform glue driver, and call it from the
> > dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> > leaves the DMA running.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet =
controllers.")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
>
> That's better, thanks.
>
> However I think we should split that :
>
>  - Send to -net the new helper + rockchip using it, as it's the one
>    you've tested on.
>
>  - All the other glue conversions should go to net-next in a separate
>    patch (once this one is merged in net, then net merged into net-next).
>
>    We can't test on all these and having all of that in one
>    patch will make a potential revert break RK again.

Sounds good, will do. There are also some valid suggestions from
Sashiko, so I'll resend v3 for -net with those folded in, and then
follow up with non-RK platforms separately.

Best regards,
Alexey
