Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118965;
	b=Pl2pJEMQKyMXmVcDSEAF+e2ZD1PSnu3ifkLk8SLBE38m5UAds+xXO+sp/dR520FMWuep
	 qHONHX0G7giIyIe45JnBbrrcWT0+BOS6goDH7i35sB+yvQwsky02gKGIDG1T8Bs3ojlgB
	 jWfgKBjFW6LV3Q8k3zpOcu7+Hms33kHapwpJSgfPISRhIh1JFwys4E9jwiqbPIa3VRvn3
	 AfD7wglIGcvrMXHd/fbvDXmsS/VkG02a91eKF0B4a2Hnvn5LxGUfGBjm32j1r/F9dgXH8
	 GIkMSU0ZJoZdmEQlGIz7coH0djxILwQJdGzL8F24ZUdhCJx/fEzr108beX/ins9HyxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DnvFWrG9d2887cTwBEs9k5oC9nhNKfQiVyrcArmbHag=;
	b=YB1O8VfRRGZVCN19GccZzw7WLP4Jez+2RQ8eFMN2IzmUoaBb+fQYVnNkXUhjgqWKxuim
	 2Ql9J1GXBdTjnkPABRDLIlsNzlzpnTOJaCaH1bXloXRSIhfGNq/cqiGdKxSBM8Q3PNB8u
	 gAFMLmZ1dKxM/7qCvtYk1T2EqGTbNxFOinLxzF48ZothmqMircCwtxV5hc2EsT8Jo/PfU
	 +MPUiNjZ+iGqBd0MVPvFnxn6rF2cryXKWNULhWaj4xgBSbBLpm0kAwsKlZN+fyQuoYKoM
	 ph9Gom36o7mhPSRPyJRr+Cp9yF9qN8bQrqRC+QPVXvwXIWXu7FOZyPf1iLanFvJDsog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVE38c0J;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD540606A33D
	for <spacemit@lists.linux.dev>; Tue,  1 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD540606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVE38c0J
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5358157b3a.0
        for <spacemit@lists.linux.dev>; Tue, 01 Dec 2026 01:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118964; x=1796723764; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DnvFWrG9d2887cTwBEs9k5oC9nhNKfQiVyrcArmbHag=;
        b=RVE38c0JNRTEO1e7MtJjfhC5W3oy4f0HVf+3DRnO82bx4PvRr3II1qEqV3ZbI0gdyz
         bqDWhki/v2DfVM2UDYqhaAm6PgRSG9O8lQyGzLv+z4Ed+ciaU126u26KslUisGyZ0KJJ
         4HnEs8tqghfuoIgpWE7gqOQI9+gR3CSHe07pdH2F6JpHRtLxe/Um2sBAhwq4bLqIMjA5
         rfcjXIWp9RvXJUkLZlftDmz8/V5JiizV8h27N5TtMt0yL4hbgXWl32oN/JudT0ehiXU5
         xnruobzimbItCBXkZhor1xgwOiMggLuFHQF5EOQdWkLDu3do46izZ0Ja4E3qsiJpYiA7
         NKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118964; x=1796723764;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DnvFWrG9d2887cTwBEs9k5oC9nhNKfQiVyrcArmbHag=;
        b=ea3iC/MRNR2GYgprMuwMIL+EgtjQ5Tft3pO6TM40kWO4pyk7s7dxOl+PbOI3EYxZpW
         fKmFu8CAfaDbr04NXmryyhhgnDG3QotpIDFGi+PX135t5cmjZfoWVOL7/RESmg8n1koC
         XkGQxZADJQRoX0MAWx19Ikd0NxIbRVUC4V3d4kR/xAl6rkW0f/9pXwN1fYa2qwZPDaJv
         yYPjUj30NWeGj7QLPzP7Le6Ds0VbfQtfA33E5GoswSI9DvYij7iuIoNSlcgshz7bOW8K
         8f9gKI2jqKl3iSx3oc8sxsIlkUsgd3mnXiCkNXHPSOYnE0VHW/eBoLO27UUwue+v9AZu
         n7HA==
X-Forwarded-Encrypted: i=1; AL+hErEE8s8d7e9Bv9WfFYHvd8r1nphBxFbGGHj5tNYYPwSXqEz/JtL1Feo71h98yEYs/WiVazSV5sECug==@lists.linux.dev
X-Gm-Message-State: APuU4Z/eAY0BB+GwIdrIVJcBucsI6jx/v4Uj8W31yqWLDE74bIYlk0xs
	o97swziFAlMjgxO/6Ik/RRwMqRNVAAATHtH03GhUXE+yPeeQFq5Bsm7f
X-Gm-Gg: AZFdTZfA7BwBFcPbDb4r8mYyNpJSw4C9rrZrTPl6EwMNmLlbkHWst8OJbEcR72Ak64b
	rls06fA2WHTHaEtSD/cpAD7F03SlDzgo/XHIo7dV4Lfqi8rrTOYyv8+Co0Ne0fVSSLTqNozbNjI
	rhUF1qGaAeU0QtDV6tmAcg8BDQKO8zRfeGpd1Hh1Mei8W4C1K+3idPfJ9xgQ6SuX5guYrWhJfp/
	KT/vUpQWKx3trgu/b9NPqOy1ZJB+w/msWP4KCUQhyY3P/V9ttU2yU5yxgbkS0Aj6NkO28n5RSPf
	pt14A7LZ0SarJSNjNQTzZU74m3ZZFjnr8sFFEhCCkXTMdNCajtzaXp2TpO+B8djGrlZwO61VsBS
	1eiEIMzj9CzIIjfBPKcOEYZHTJzvwTHvOuHF/uA4+nD332TjV9LR86dJogTIe7o4KwOZOePKT2w
	M1yPMqRvXeiPrj7YOJyaT9e4dQJl64ubVe3wt5D1q3EXdDass++oa+88m7J6wiONkclGyKr7Nwm
	z7BGmBqaJd27DBtZx/TO/L8bQNQv0tKinGuol4AUTLS60hLKs2wo4QHoKUCMT0zZ9QHCpPxk7b8
	P5mo/C1txwjQBLhwh3+9c3M4
X-Received: by 2002:a05:6a00:1d99:b0:88d:4241:9fa4 with SMTP id d2e1a72fcca58-8c87c486ba1mr21386225b3a.11.1796118963933;
        Tue, 01 Dec 2026 01:56:03 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4c43bsm19023321b3a.26.2026.12.01.01.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:56:03 -0800 (PST)
Date: Tue, 1 Dec 2026 17:55:56 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: srini@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, dlan@kernel.org, me@ziyao.cc, aurelien@aurel32.net, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	p.zabel@pengutronix.de, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/3] nvmem: Add read-only SpacemiT K3 eFuse support
Message-ID: <22wk65eoc3uetcif3s4tmur5mtmvntrfgbcjo4wbt4d34tgu3l@bheabe7v64w3>
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-3-duge1256@gmail.com>
 <DN8BH95I9G6U.17LCLAR9QRLPS@linux.spacemit.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DN8BH95I9G6U.17LCLAR9QRLPS@linux.spacemit.com>

On Mon, Nov 30, 2026 at 06:04:18AM +0000, Troy Mitchell wrote:
> On Sun Nov 29, 2026 at 2:42 PM GMT, Jiayu Du wrote:
> > Add read-only NVMEM access to bank 0 and bank 7 of the SpacemiT K3 eFuse
> > controller. These banks contain temperature calibration parameters and
> > other configuration data.
> >
> > Banks 1 and 2 contain the root key and SSK. Keep them outside the
> > readable NVMEM ranges.
> >
> > Reload the shadows during probe and cache the data for subsequent reads.
> > Use a 512-byte NVMEM space with bank-based offsets and keepouts for the
> > other banks.
> >
> > Signed-off-by: Jiayu Du <duge1256@gmail.com>
> > Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested on CoM260 with both the vendor firmware and a build that skips the
> eFuse reload; nvmem contents match the shadow registers

Thanks for reviewing and testing this on CoM260!

Best regards,
Jiayu Du

> 
> Tested-by: Troy Mitchell <troy.mitchell@linux.spacemit.com> # CoM260
> Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> 
> -- 
> Troy Mitchell
> 


