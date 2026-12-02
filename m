Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211707;
	b=YVY15yCJ6UvAYPDFZT9+lymmscHp+lyzNvSMgaNmkE+Sj9Qzkh7tqcJYHQ3A7RXZjVdK
	 f4S3arMvs3eVgWj4IFOKv0onSBAsJKKSknh92DN/wtJOV3kjqEzapK63qthXrbOljxBf7
	 QgZt6dCkyaQENc+sqY+DGH7ca7hgH8p0Gr7mlbZYRu3+CX0Bbr013OXxelydvaw+yaU3K
	 +IQ3jlYSQKUZ4q24PEm3/WeDHfICJlqBDebOfPettX53B39vquehTIX35Pg70sh/K/kQW
	 j6HgTji8+he+yh8eDoGquKygfXip18GoyxBXKHnSse05NlbAN15ELfR2U3l6AGi6U8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=X56bzjTqyGmZuluCEVMYXskdJ0C3OmvHEUgFFRTsorQ=;
	b=IP/qoSnheLb8izfVT8Q2ZVmYZagyeTfaOOR+2C4fw0pDawwTQrSzdYkcGAFtYPBwDBCH
	 pmvEyl9yzbopOMP2I/PGh0pS4xTwh6WGbXsw+vvZFzJxYwVIaX46FqQWsYOfYSBTX8tCq
	 ULhT11tRt6MtEfuF/0TvzW2Zz+luM9Nnv1RSRK35Kz99QGaDomX50PSQIEc5qfN0r03g2
	 /RLNVOJaI3Xjo7MysFG5SdPx3VSyqNwhY8Q96vlYps0FErpVA43ugDVdy3tfT7xhUqapJ
	 W5Lw1iVbpU83/4MKC1XScHSw24IL8Xm9d0wYcuSjeWImgo4slknG18Qgm0W34Gp0TAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNawqL+N;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20FF606A323
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 11:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F20FF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNawqL+N
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so2320591a91.0
        for <spacemit@lists.linux.dev>; Wed, 02 Dec 2026 03:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211706; x=1796816506; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X56bzjTqyGmZuluCEVMYXskdJ0C3OmvHEUgFFRTsorQ=;
        b=WNawqL+NLTxxYaiNPTe9b79jtT304gqCCOJucN29XU6Eye0rFX4KEXGJCRdeD6K+KD
         f2AszcxK/KhcNOR9lhQcN96rB5ILcWSR+xj+F5FPXjR4gA3p1splQAXqTuYbPji7NsKU
         YWniG+KKWBK+43+2Q5JIr+jzq6xQRIX7R2goIrbnBASP1VEqnTvNKMpG8Y3KPOIRZWQY
         Na4FoFV1+zstwwA17QBu1KWHiXJdbx+I8hrrXR3qMn39stCy7NcX0oVadiBLonqqHQ7e
         QV8OUSCl99u8fIYbx8BWOdc2dWvkr0N4ajv6ZBLXuoKRTMnvWv40xXu+MpE8m73mzSOe
         DkYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211706; x=1796816506;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X56bzjTqyGmZuluCEVMYXskdJ0C3OmvHEUgFFRTsorQ=;
        b=mjitRCtGN3F8mL2VK+Oc8fq6Vmd7kLzg/GVonQfFMWvlYRMtfaNKz7xnamaK+cdxQe
         f0rFhMtTgl3kAp8qc1YOtLv6kN18ClXz9osIqlbauS3Aspljbht8+Zf9+wA4mDGrGmM6
         hzdwZBOn0H1ZlIx0YUoqOPOfpWCN2AMdwAK9u1lKrisosGTEkhSVBPotK3SvK/gETbEj
         TkV47ZQ6SUXjjFs25XQxifoCgWP3CTdsYnEl3GOWBYoIZ+xROZzll8XZlhNROI5CnK8J
         ZNXs82kav60LvwTWsEp3XAds+Tt9bqHOwWZLil6WrOpD0vs1S9OJ7rzC4k/z7ZBOnpfq
         s1fg==
X-Forwarded-Encrypted: i=1; AL+hErGPJU+Fk2c+rmI+jzntCjoLhqb9lCSEIvgCpqqjM4E/y2QyM3U+V9qvI4cEO1FqsfQiBud8170cAQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/7iB+a2hAMXxRw7hqdAid4oHwh/D+fG4UM5bWX05h88Vm1cDNj
	ddzjjYJUZbIYbXSLUcOrJH8UOG4e4m6nzjyqPaeYOcq68RIqHI5tAsyD
X-Gm-Gg: AZFdTZe73aPfgubBufTz1bpyuBA8cDsVk8xGnDlyyXFMue9t8XrAtkkFDYU0k4Q1RBP
	Lrd8JUznWd6MQI56tFfUTC2SLjYofhGkfWK1vmJD41jQPqotMK+GLDA+FXYV2mvp+GgxnwLSRwQ
	PzYQ5FQKJiwTKVPN3MAwtKItBJr3/IT+a4tqoz85TUU9OV9OiUKMWUp80HsJre2QS+L8p4qDKkd
	PbleFUM3GIaWkivMP8h7yVZXESgAqtPDcpMA4ht44yJXU5t2EJaINPXk3r5V4TQ3f2EwDJ6oQ2B
	JPOFZjDddlI6RgAU1MW/tGPvpfURdtqoweDQntVpjP/gGAwi4iqaGHsLXmQyehwPSha5YMr1BIF
	IoUP5DKCiUNKkh+I8G5NOs9KBKeCSqhgef4XNTM070sxCqXtdk7aRiB6yD6QV0pxeqiOsoCT3N3
	4dFLBQFsr50ZaLDM4CgdJGuGgjCB2Fsj3qxVZ/PnttdMHgVP8/U8nb/2VS2cVNzMmO5Ex4Iu/TY
	sOowi7Cw6qxZkHaGcczHVgv1YANvq7RVmsHYhbH0kNVIb31V7FmZwRxy2QCtjWcE7e783oCSKe3
	KPPk1e1Gbvv7UhqWJXQBbO4Fo1AWKNqRWxwT9h9xo1DkMH3mSi3O7HLUyy6rmQ==
X-Received: by 2002:a17:90b:4d11:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b4d00bd2cemr30988086a91.51.1796211706077;
        Wed, 02 Dec 2026 03:41:46 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::2032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b8c2fcesm23931138a91.4.2026.12.02.03.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:41:45 -0800 (PST)
Date: Wed, 02 Dec 2026 19:41:37 +0800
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
Message-ID: <98410ce2-7a6f-4645-9081-6dbf41da0164@gmail.com>
In-Reply-To: <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
 <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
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

Hi Encrow and all,

On Tue, 01 Dec 2026 19:33:30 +0800, Cody Kang wrote:
> I tried your reproducer on the two monitors I have and cannot
> reproduce it. I would be happy to talk with you off the list, to get
> your logs and to send you a fix to test.

A follow-up for the list. With logs Encrow sent me today, I think the root
cause is clear: when the ViewSonic VX2762-4K-MHDU wakes from standby it
drops HPD for about 1.4 s right after link training starts. The driver
does not start AUX transfers while HPD is low, so the training fails.

I proposed a solution of waiting for HPD 2 seconds (maximum) and train
again in this case. Encrow tested the change on his four monitors, result
pass, no regression, including that ViewSonic one.

Here is a chart of what is observed on ViewSonic with this proposed fix
(not to scale). The first two rows are a monitor without the issue
(majority), to compare:

ms          0       28  30                       1438       1647  1653
            |       |   |                        |          |     |

HPD         ____________________________________________________________
(majority)                      high all the time

driver      enable  trains  video on (about 50 ms)
(with fix)

HPD         ____________                          ______________________
(ViewSonic)             |________________________|
                              low for 1.4 s

driver      enable  trains, fails  waits for HPD   trains again   video on
(with fix)

For a monitor that keeps HPD high the fix adds no time: the wait returns
at once and the enable takes about 50 ms, as the second row shows.

Thanks Encrow for the report and the testing.

Cody
