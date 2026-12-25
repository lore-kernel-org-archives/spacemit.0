Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175036;
	b=CAC8Vu94mrsQo2DxkC8xH1mJ8rS8fZGF1zSuMBZwTgRd//2RZ6pJUxgj+lDOAxga9NsH
	 ow+b1KF7FWKlFEqYqcUKKLW0mc0R56kuwRaztTeeSXwvP6hHTD/UMxsHLiPTljTNiLOBT
	 pMTvVDfwrq8S3mySLX/27hGG7kqGx69aCPQQE2V3RUeSJrWk80BDpTszO0dl4NO4HYo5L
	 tFm9G18kMtryfgmyxShKPAeoAhkdhQJdZdFLhEUzORlEUq/o/7k79b5OH7c4s1ufctpCT
	 P1hpRiSKmLeXXLTuhErCpXzsRI1Pq+PkNMs3VartPS/ySU1IBxfF2mRfznZ0A8sMikw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
	b=z6lN7gBjrxO7/xjscVvZnpyK23ibgt6a9x42GxF5kRzu1FoIyvwo6b+wUk1PgCSqha64
	 WS1JQxK0xs6+to+ULcB8Ck6KBP1+T1FAwpNeWqnAohwC58I8fZgilGVfZHdYJ22cIpqYz
	 IEAQCRjBLV4leuwitt9nWTBE4rIVfX5PnvMBEZ9iuvDX8UgzPc8x+nAINcVNooaJh/ldC
	 KdkVDG74LeuNpbUSoNvfvrvMNhpT0a2tWofsnwGG/9Ln/2O/i59AuQo117i0Gg1c3gd3W
	 vaLXoVqEYDc0uvxZRAZt7ewv7UOn+WnfTOk98nsBPfTl8OcZo/ki//glAnxu96yomIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0o/OMTK1";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A7E606A320
	for <spacemit@lists.linux.dev>; Fri, 25 Dec 2026 05:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A7E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0o/OMTK1
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so4116330eec.1
        for <spacemit@lists.linux.dev>; Thu, 24 Dec 2026 21:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798175035; x=1798779835; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
        b=0o/OMTK1HV+77ZNKlQILA4i9nGqam7Duw8XLDZoJ7jcdt2c+JfgU3ytWuewRq1+a3i
         /fGi0LtfhiTSHCu0X0zOFkUfoXmPJ7m4YMgAfir1V/qvo4KeB4A/TIcaGLi9PInrvWgZ
         c0Ve2s+hOpJj3i7YT5VN9RU8RniFcPXtbhdsR0lV3ofpcu/HpgqYd2kYn3h4ApKamM2+
         rs3ZrBHvSKNSa3oXrBHpk1NYsLei8z28Ozr85Cb7xlQZGolXee/65Qv6X5qwoQ0NMZTp
         BC9B11n8V1We8U9Asb7gRSq1dxWQpgdtKMomEJPZgbi9ZnyHzZsgQrKU9kFidOsYBjRr
         JGbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175035; x=1798779835;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
        b=YWL8qv5d4qgGQ20pbt85S2EIOBY7ySw4ZXDEKfQ7lY5GHCP9vTOOzZSnacZw+sESNT
         Wamxz0zrdHGY9VVurRS0DG/c6eQ9IfQufFJO9IzQOtcxINnqixWH2cG5O09MD0Bf3gAd
         A0MLKJDcIAS9c7zAxukcH2LJBk5C7TWAH7IQwKDH+x8MlU1DAt6e+tHfEBdplZlRO8tL
         fvQcg0Nuj3YzBH5NBqqXOxtp7GLGn0y1B1y2LISiWt4ACIbDPSuVSdjTq/bm5idCgPRq
         5DBmQYlUDQ9e21rvEnpHccdqRSyjv2LJCdYtk07S+VpKCoLiixlzcSH9agC5sSypuPNb
         S8/g==
X-Forwarded-Encrypted: i=1; AL+hErGVOQlt+6WUqSVvIxhK8diGbpeVdoEz93eZDwneAQDk6ZQgAAbNa0pYyCYHVZ2DnorrfLUujCQT5g==@lists.linux.dev
X-Gm-Message-State: AB4q+uE+e3lhX1sxHl2lyUXqxYIiwIMRXTawUPFPZt+hGfGxpIXm1dTq
	MkMjkSsmfLA1NIiX4XxoaivjEWXEZ5q1GrdMQM56cKSiL/ClIgEY1Ypj
X-Gm-Gg: AZFdTZezLcUDXUwIZgHNqqVXrHu7JZjwxYEWeHqOKlZfakyBewOHgkTXRCBA4rMzpZw
	ji3cN/l2mQD9XuDbtZvL+RXeOoLbqF61zmnGQGICILEOzcnfYpMC3LFdxjr9s4xl1kotSBVlHv6
	SGODY3JGSQvUDhDJPLqfPCX2j3Xq3cxeqSDHXYhf9fojD4BJkUi83ML3Cz1SRgVa0SrPSO/4gyW
	vwpNTvrK53wJaEWy5J9tE2C3s6WrM84z3sVG7d66CAhHq5nYbY4G3qHwtewK4hjwVq40QocrHOy
	K0M4L1rKQyub/HjZm0So5U4J6xZmO8FtD+ifdk09Yy+RRi8oWbmYrF/32vXqi4l3MADC6Gl3lLp
	xXELdIeog9W2MxvGL0Yje20p/t+DlbUOFk6P2M1whCHaU2EQtbYx0IGYLtU6eZGPztXyCR9DpGL
	WViF9KYmTaVPnRtIkq0tnmMfFRv/SOpKd/Pn4aANQiQK8/0GXRhkNYcuxFKLw6K+u+RnVkyQkKG
	ZTLwdpE6KlA+UNptaSS11lho61vEGF8GswwwSxoRZV80/jwcA82AhK0RTU32RCv4M90M3DNYJRs
	9/3RdwCTF2hmSE4kzxrNk1BR/Xn63Ioayog285IWbFaHTnIWr5DuRGJtCDUH6wuwBLYI
X-Received: by 2002:a05:7300:2d07:b0:38d:1765:c190 with SMTP id 5a478bee46e88-38d1765c3c2mr7559432eec.28.1798175035123;
        Thu, 24 Dec 2026 21:03:55 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm53721991eec.4.2026.12.24.21.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:03:54 -0800 (PST)
Date: Fri, 25 Dec 2026 13:03:29 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
Message-ID: <pfpe3625k2auikn6yvm2cyvtisslmo4d6urx64hxktdtivh3ub@w5btukyo4yay>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
 <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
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
In-Reply-To: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:55:45PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> > +{
> > +	u32 val;
> > +
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
> 
> Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
> glance, as it reads like enabling all 32 interrupt sources rather than
> masking them.
> 
> Could you clarify the intended behaviour of this register, or perhaps
> add a brief comment explaining its polarity? If the hardware behaviour
> is not fully confirmed yet, it might also be worth checking alongside
> CFG bits 25/26 with SpacemiT.

SpacemiT confirmed that writing 1 to an INT_ENB bit masks the
corresponding interrupt. There is no separate global interrupt
enable bit.

INT_CLR is write-one-to-clear.

I'll add comments explaining the semantics of both registers in v1.

Best regards,
Jiayu Du

