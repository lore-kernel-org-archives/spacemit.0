Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232816;
	b=qtvdw1EJV3zTsA3G2pdKhO26kVl/FsgrgXAaQB1JrhceecAEkDyNqb7hBoUjXcUDCed6
	 4w7lZey4dNCC0ONhG6nG/4ImLmHgsZ1WCO8OncNl3PbhgAyXD1NQgLKM2zeO0V6ZtB54e
	 Hqn480lrcrN6ZmVSOr4A9gUpqdSM6+ay6G3aop+bEJrbe5pEGCXQzaN8xSStxENITG9Ub
	 yQ6BaGcXutE1HUQXVw0ucEFvNs3jkK5On1ndD+JG5NJ7TJYcgnkanSdEa8yZLiZeslVXM
	 DHQghGoscAs+9FwbgCJBwP31S+RDDGfw60UxEGFa/Y0nHhFyVoBF3CO61bg3q9ZYK7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232816;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=21sgcIe34uabMJsrs3buhY9IFT2BlRgsdznSkcYC4JI=;
	b=mAABUkrXXZjVczinFnm5yHpvJPYtek/cfIEePbB83Jw/UpQSSho2RbnlwJ4Chd+9/cwA
	 q92/DHuUNINncOPjaxUGUO6mw3xXZhuObYKaWJB9X9PYY2baqLIaz/ziqCkZwtQgMr+V1
	 PsSLXqFt+OwfMTxka3/9aZzR8b4NFRGGuYR+Hr8uWDFbAnqEBgsxeZUDXkqmvHH7XJYYX
	 rxxZXCIxM7sh80utEEZa1ODVWPsLezJYRyf8rZC5qoulzSU6R75iqBD1Ov4E9JsXuphtx
	 wfDjjjBUDDc3ryrCyj8nnynJ9/hxl6y8xfPwkYAm7S/O3fwF2spVQgJwmmIGYth4eGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Y3aJhY4m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D538606A323
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 17:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D538606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Y3aJhY4m
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C0E49200EBD;
	Wed, 02 Dec 2026 18:33:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796232809;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=21sgcIe34uabMJsrs3buhY9IFT2BlRgsdznSkcYC4JI=;
	b=Y3aJhY4mCsMtDXB1guRsalZtZZR8cwCBb+KJnxLEO5hjgQCYESdg77K8ounVIb1zCjDrln
	0R8MIVgJK3aXTwVhI5MSlDwe4Q4IlZNtMAgCZ1ShGMt6ylBPrroM49H1xehbzaU1VBqF31
	gjM7m3SYKubz3P8mldIXWO9+7ySi3uYXFazGtp+DyDV3+WxDw7e3O5vDLP04EtGigsc45s
	Yi7qLDwg0k+N7BVvyCYNhpTRtiUo4JOrcyC+VdBYGmV+nuB1Dlhl+iOzNPQQ3esdjfClR3
	UCvjTM3c7N2p0RByBPN6cTQxynK+B32eLk6cXBX72uZ73euR34MKAA2hdVq35g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796232809;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=21sgcIe34uabMJsrs3buhY9IFT2BlRgsdznSkcYC4JI=;
	b=c4D6/e/ln0UV8tfLToMqXXUxGyshbWnL7b/CpnCi+dIy0z1HBc7jmZxoCQ8HHMEFXQHuUT
	7Q3fQrFZhGBOOps6NvuARl9d003dohvGeBDGUZT4zLyMEjz1TWAGsXrzSnu6Cn6jgWVwHO
	K4cLHqlB07WjoXhZ+XSgYwNqQt8gRfu9jhCDR3lbbvhd8J36xwoHkOJx5igsdPElHTtYVa
	NLecYj2F6Ujtn9U4NHA7Vexzxmz715BTiEJ0nN8pIIKSyTb/7semTH279i3bEXAeEo1mUb
	1JCewkGm1sz3vkP3FrvI22ZFU8nMUsSQIREYdPYDVuZ9aPUMgORIjUyO0BKbEg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796232809; a=rsa-sha256;
	cv=none;
	b=dwglRVS31uCEkj25fvmY7C0JFghEfj7B9s57yfFTAfBbGZEHfZvJdaeX2/G4AH0XSeKlpC
	WFxLr3TI9shTsQvu+RTVDjXJ204LHyDQ7qU2/6iHCq+rALC9V6SFYBm30lYQiNK6DWLn1a
	qVWwcptHdj1JkSVuz7A7TfoqPkQnpB8zqMT9SsDQrHPETZkgbVDAhhVebzK59SaGGhnBQG
	K9pCNtmGk6Hpy7ngEZerM0A9WoKcVPwpyjMBUR6Pn9bkAXenl2b6n7pbqTF77OSQnMuZox
	/rLbhg0yLeH1njm4GuAFeRt+Xvu8aQPKXasgZWStaSX0kParsTQVD64mzGIiww==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
Date: Wed, 2 Dec 2026 18:33:27 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Liu Changjie <liucj1228@outlook.com>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, spacemit@lists.linux.dev, 
	linux-riscv@lists.infradead.org, Yixun Lan <dlan@kernel.org>, 
	=?utf-8?B?RnLDqWTDqXJpYyBNYWjDqQ==?= <frederic.mahe@cirad.fr>
Subject: Re: [PATCH can-next v2 4/4] can: flexcan: document SpacemiT K1
 hardware features
Message-ID: <20261202-hopping-alligator-of-destiny-6d8b38-mkl@pengutronix.de>
References: <CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
 <CH5PR19MB997156B61660E31688E1F05772AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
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
	protocol="application/pgp-signature"; boundary="jyjpypy6zkwp7eg5"
Content-Disposition: inline
In-Reply-To: <CH5PR19MB997156B61660E31688E1F05772AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>


--jyjpypy6zkwp7eg5
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v2 4/4] can: flexcan: document SpacemiT K1
 hardware features
MIME-Version: 1.0

On 02.12.2026 22:57:34, Liu Changjie wrote:
> Add K1 to the FlexCAN feature table. The K1 data sheet lists 128
> message buffer slots with an 8-byte payload. The current driver uses
> 64 mailboxes in Classical CAN mode. Leave the IP revision and glitch
> filter fields unknown.
>
> Link: https://github.com/spacemit-com/docs-chip/blob/06f141f49e02003f18c6=
07056233822a7b1665fc/en/key_stone/k1/k1_docs/k1_ds.md#can-fd-interface
> Signed-off-by: Liu Changjie <liucj1228@outlook.com>
> ---
>  drivers/net/can/flexcan/flexcan.h | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/net/can/flexcan/flexcan.h b/drivers/net/can/flexcan/=
flexcan.h
> index 16692a250..8e0edccb6 100644
> --- a/drivers/net/can/flexcan/flexcan.h
> +++ b/drivers/net/can/flexcan/flexcan.h
> @@ -32,6 +32,7 @@
>   *    VF610 FlexCAN3  ?               no       yes        no      yes   =
    yes?          no     64
>   *  LS1021A FlexCAN2  03.00.04.00     no       yes        no       no   =
    yes           no     64
>   *  LX2160A FlexCAN3  03.00.23.00     no       yes        no      yes   =
    yes          yes     64
> + *     K1  ?         ?                ?       yes        no      yes    =
   yes          yes    128

Please align the columns, if you re-spin the series.

Thanks for using b4 for patch submission. However don't use outlook to
send your mail, it breaks tooling. There is a web endpoint to send the
mail:

https://b4.docs.kernel.org/en/latest/contributor/send.html#configuring-the-=
web-endpoint

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--jyjpypy6zkwp7eg5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxBWZAAKCRDMOmT6rpmt
0q9eAP99loukQrbXDXvarqbDL0rXEEwYriAQqcptCw4xHZzNJgD9FnDlSUuG+KDn
bvt6vOFRFlEGiVckYLONv3rGMeVd4QQ=
=djLo
-----END PGP SIGNATURE-----

--jyjpypy6zkwp7eg5--
