Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027226;
	b=avmZnSEc4n1mQ/odv1FeiUA4BbXyqVhmjcfJS6S4ImQzsvrlKKh8JTy4aK6p5OLebtlB
	 PbLYsNHfaNQQfKcsCLB9lc53ZB5ls3Y8oBD1Fmk0+J7EoBwQScVF5PjL0VWvsBstY7dyX
	 z+vt5k7/xxqI0H1Y27jbe87PTy0XxRqZLFSFfIM0444KQajwiUAbcz0+ZyfcPCnx0iaCe
	 dGH+x0jR2KHh4Hyr7kMmXZVI55kxAyAzCUFJ/FR2fKczpDKf5aCLI3k5YpI6+Gb2GFsE/
	 UTw2OYHeM9+EY46KhDDdy/M6SMMaiWUc4vU5Ctw2YhnK/0oZgDbi3AimPqPyt/qyLfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027226;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=guWOb7yR5xDB8kwOzwouhhaUEmoJkc1WOLdHGJmNrAU=;
	b=emrITSn5yQl4rOvFDnKW5nTTaJrUg4xw/ArxZhRq515DzNXWfxLFQCKIrKAMAAS46+rr
	 SF6p/PFTCrfICWXf729fnRGVnCs+fWqjDmtAvk2ZL6qUvMRxeBXp1plygTj9s3NCB90+O
	 XyuYvNN7VPXza4xwdKllGc30Htgo2S6b+jny7fDM7Edfi/RU/BTYeQqfcrgty28VcZtM5
	 QOnU+QXFHwSP6YKchV69I7Q7vXf0MnAFPxYgXjqs2fAcyHoLkUu13tOTF1r/rovz4NPat
	 iuJ0RAvbVEnT0OiQeg4EN1FRWBeh3823CGcd50tkuibQoXqQzsqbV+8o0qDLLarkCXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BWZOrK2A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB65606A329
	for <spacemit@lists.linux.dev>; Mon, 30 Nov 2026 08:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB65606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BWZOrK2A
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EB131200037;
	Mon, 30 Nov 2026 09:27:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796027223;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=guWOb7yR5xDB8kwOzwouhhaUEmoJkc1WOLdHGJmNrAU=;
	b=BWZOrK2AuysNYbEzIHbcks9vsPW9xj5zbr4eTqoeQeJji8JRiHdBar0lTHQx86q5yHMqYz
	SMWzyUVPHiZdsHg+yEkyuaH0ti4Zvb36/Jj3rt7UNbDeYujfUaPyy1kg8Yzd22Alkpxyk8
	qdYAxiVFARONO+M5mUpbnGgNYiNqELFxfJY+NbppWUafgGWI7pOFYeHUXwEDbgGwoGzARz
	LLbWJMSIxh1AxirWjZwiG4M7aok/wuuoVNH4TZHbyxVlB3KAjpRkUlomreUyFjglxGMD9n
	LQdJLWV4nKxh2XB+NgCeAVoQ9s5NwAZuY1CuyxiXD3M47Rce/8TbpAY1kpIc7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796027223;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=guWOb7yR5xDB8kwOzwouhhaUEmoJkc1WOLdHGJmNrAU=;
	b=FmSSklN7aYsSLPCXCHvhoAoBIgCXoiCp79qKJYmGNUyVMNso2jzXZBnIhOLRJzX1VGHRbZ
	R5tQetkmfzsZ8J4v+Psw0FgKpPoQJp5E/TeEUnSadtnzPJuJLLFR2DEfmqaprgXKG8dGCr
	ih0f6m5vVKpEX/YE5oZlqMFgH1H0tecxjzzhkoD3mtoYhJuvCpdbiVD2poE4aO6IuIRKWZ
	7xAzmaUN0L0U3W15bo+/s2B6K5v7B+QmCJ2HX9l5c1+eeMDPKTjGd7Q7L7xhU7pR0P7Q5d
	9IjMSDO+kDj1Aa3/MVqWN/QvCNOWgNqL8C1mrkAljzLx4Qkz82MG4SDx8QhIEw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796027223; a=rsa-sha256;
	cv=none;
	b=M+LcWlrvhgzWZqt7dk6lJOFMx00gw8stOv4PlULf+pFuZ4GW1g1p701Jti7JuQeAtjkeBf
	yS9xwdrFEIfKOIQnGtQzvkwPXUEK9PLF/5G1YGETSaDjHDq3T2OV0humFxaKX4My+gNhQK
	AmUnaiw8K6aNcbciOXxxWvm0GOG1Yt8LM/WZPdmG12KSAUk7jj6nmdmXy2ntdW41ZJux4d
	5VuRA5BbWyxPAoUzgVGWvXx9FK/o0DL0Ix+fO7Po95BPC7UBF1EMX59anulLmM1UYawmU1
	obxda8zneTEQDxBsGG0TYW7gvuR8b9mf+G7L/IRyBA+mth8YIxWLxAAqleIh8A==
Date: Mon, 30 Nov 2026 09:27:02 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Liu Changjie <liucj1228@outlook.com>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, spacemit@lists.linux.dev, 
	linux-riscv@lists.infradead.org, Yixun Lan <dlan@kernel.org>
Subject: Re: [PATCH can-next v1 0/3] Add support for the SpacemiT K1 CAN0
 controller
Message-ID: <20261130-witty-casual-mastiff-6e73a5-mkl@pengutronix.de>
References: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4geqfytrsvpdzchq"
Content-Disposition: inline
In-Reply-To: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>


--4geqfytrsvpdzchq
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v1 0/3] Add support for the SpacemiT K1 CAN0
 controller
MIME-Version: 1.0

On 29.11.2026 21:53:58, Liu Changjie wrote:
> This series adds the interrupt-driven application processor CAN0 on
> SpacemiT K1. The binding describes its clocks and reset. The driver
> initializes the ECC RAM with 32-bit writes and uses FlexCAN's existing
> CAN FD mailbox and interrupt paths. The SoC DTS change is separate.
>
> An earlier version of the CAN0 path on Orange Pi RV2 received
> 4,617,536 of 4,617,536 frames from a ZLG USBCANFD-200U during a
> 900-second run at 1 Mbit/s arbitration and 5 Mbit/s data rate with
> 64-byte BRS frames. This measurement predates the present can-next
> rebase and the change making reset acquisition mandatory for K1.

Can you also update the "FLEXCAN hardware feature flags" table in
flexcan.h in a separate patch?

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--4geqfytrsvpdzchq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw0zUwAKCRDMOmT6rpmt
0swlAQD2Ly2xnK+uoKLUrdYzbIzvxvEBZeyhyRJlTQTh4dJTrQD/WIs2KMDiWrau
P6Z9og+FAtB2gbtwvkUmaj7qI5dMNAo=
=GfqO
-----END PGP SIGNATURE-----

--4geqfytrsvpdzchq--
