Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796907735;
	b=zQ1QiSOCQfnCryOHg7QPp60FJBN2VViG5H3W27awI9aFApk4TbCloRnjLPc00eMKlXhs
	 Irp8gpUa4KgkDioPTS6pp0Jap4PGhVo+7N1azEtgatX0QIw2eo0vWnOObb8IxTCJPigmQ
	 /Zug4Ar3zT+aDpuSBIqjp2ASG/Dg86o5KgiXsjWDf+HlJoMeGZ7V6CCotSgo+v6+RpduM
	 LpQ7qlnWRq2jR55qA7e66IcGAWtwxzCRiHKSGZNrgdU0hKYWGKxeaJmJwFs/HUJgKleXX
	 YzFxacToMmxrD9pUMgk9dzs9b+PPw/VtAR/ieiNRyWu1UTsTHekYrFw5lNhvI5RMZ+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907735;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=x+yxI3Ka7/kD3nN4XjWAABxQ/DVoXZElY/oKlJusDoM=;
	b=UT/msc8P0Z8TdcafRvHlR/ayCmfYnNO2SqX1+rHVgpmB34OxTtApzYxttkNjUW3/Iy69
	 /zH9uQywOvvmjaP7HwdvR+5pgznhgk0nX+TbaVnOEa/RUKW4loxR1zr79SGf2uwK0G3ZS
	 75bn41XptHyr8fQuwsC9zfIUAy8BVGOB+o1psQpCJIKWKRWVIW6sAzRI8rn8efP3z11jV
	 JzdsYDdszk8lLCd27v+0S9pLFD7E5qtQ6TmGgKOLaSbU1hV+yfo58/p0phQnwwgKrtVIs
	 SSI1Op9VSSmO8BXhrBjOHH/x8qLZ9B6sBUoorwyNpoegFZzek2Im7qEtMdjJ3qYTPNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OsfovoaF;
	arc=fail smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34E0606A325
	for <spacemit@lists.linux.dev>; Thu, 10 Dec 2026 13:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D34E0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OsfovoaF
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 55971205C59;
	Thu, 10 Dec 2026 14:02:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796907733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x+yxI3Ka7/kD3nN4XjWAABxQ/DVoXZElY/oKlJusDoM=;
	b=OsfovoaFA0HegIEOJD0RC4w4aNehyhfHgQ50nLeQ8oihkdPS+bmH3iWI0KNsuf7OW9jI0F
	p1w2+GMV8lAkcHQ5txTdMO53/O0qk076qqZrN239jHlTuQgnHfAle+1shcJ7wYxUutms7m
	CDDn0E3WrnUkR82+xfMjLeMcgCrGNm6Mghwke9nxSkWkCqkyvI8JdqzXUbMikyKfOinuax
	2qT8vZk+wxVCUCPfaANkapbAWmvVspEiJciYOpMr657ravy3ZJ1hpS8p92t4cYeLnIrThK
	o+Y1lhrqUI01TgPepJXYG4byPOmbMmTsfdjqqFmXmuuY4fzm4i3KpQm/kKx7Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796907733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x+yxI3Ka7/kD3nN4XjWAABxQ/DVoXZElY/oKlJusDoM=;
	b=MA/GXK+EbcKZQIAwhc3GCu5Ql+7viylTKuNMs22s4s0cSESDu9atk+uN0yOtz3hJKjvBfl
	prMcnT5mtJCkT6eg1VBNgFuyPAiQ9jLYbFFORZPLe01kYo6YPG8MyObxNiS8lyA48bjjYb
	yCEMgOxyN3c20sBLIEMbURVyLoT8s1m2fe/9jB/N4kGRNbqbF3EITs8/tf/zrfy1QLPCAM
	Bf+ohPgoFyk7mIoDmRqIEr9I+R24znmfbmZWB/9hhOjVEEvsh11Ab9pJmPwTdVETbhlb9T
	Tkj/R1j2tR8AdEVA7KbH+W+HnaYRowcmg3ezdbugrpEbKLlxkaAQRpXBAEGmYQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796907733; a=rsa-sha256;
	cv=none;
	b=S8e+cTKhlIPlnwIn9NOUlERpy6cS8uS7HzeMhf5uLAaS9nLdkbaJZ3Oc/byEKPRjpHgwyt
	n9GRujRdnINwEOnH8KWZiVzt3Mr799A7HP4ams9J25yfPZOUk4XRw98tys9aKT9VzDl47N
	2lTtcv3prxcYmdw24syrgr/yx2GwB4Rm01Cr65UWe+C3YGFrq7xVqiDK5ItiBWHH3220Ta
	MV428U2fGzO0qK37ZXI7alTQPKKiP1OPm+egdRNdhle7yN+twKdU+xYfIiO1udO4hmPZ4l
	TRIPgr1isj9AT4QVHWS70mx355oU0MZ7oxtNWweaCLDXKdXE+DPBMf8axwyBzA==
Message-ID: <03f99ae1992a421386576c364b339a27ac5fe443.camel@pengutronix.de>
Subject: Re: [PATCH v11 2/2] scsi: ufs: spacemit: k3: Add UFS Host
 Controller driver
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Yixun Lan <dlan@kernel.org>, "James E.J. Bottomley"	
 <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
 <mkp@kernel.org>,  Alim Akhtar <alim.akhtar@samsung.com>, Avri Altman
 <avri.altman@sandisk.com>, Bart Van Assche	 <bvanassche@acm.org>, Bean Huo
 <beanhuo@micron.com>, Stanley Jhu	 <stanleyjhu@google.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Paul Walmsley	 <pjw@kernel.org>, Palmer Dabbelt
 <palmer@dabbelt.com>, Albert Ou	 <aou@eecs.berkeley.edu>, Alexandre Ghiti
 <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, Aurelien Jarno	
 <aurelien@aurel32.net>, Jennifer Berringer <jberring@redhat.com>, Trevor
 Gamblin <tgamblin@baylibre.com>, linux-scsi@vger.kernel.org,
 devicetree@vger.kernel.org, 	linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, 	linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 14:02:13 +0100
In-Reply-To: <20261210-08-k3-ufs-support-v11-2-de2596340591@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
	 <20261210-08-k3-ufs-support-v11-2-de2596340591@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Do, 2026-12-10 at 11:06 +0000, Yixun Lan wrote:
> SpacemiT K3 SoC consist of UFS (Universal Flash Storage) Host Controller
> which has features compatible with JEDEC UFS 2.2, MIPI UniPro v1.61 and
> M-PHY v3.0 standard.
>=20
> Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
>  drivers/ufs/host/Kconfig        |  13 +
>  drivers/ufs/host/Makefile       |   1 +
>  drivers/ufs/host/ufs-spacemit.c | 610 ++++++++++++++++++++++++++++++++++=
++++++
>  drivers/ufs/host/ufs-spacemit.h |  52 ++++
>  4 files changed, 676 insertions(+)
>=20
> diff --git a/drivers/ufs/host/Kconfig b/drivers/ufs/host/Kconfig
> index ff170c0b6da0..fbc0ecaa3bb4 100644
> --- a/drivers/ufs/host/Kconfig
> +++ b/drivers/ufs/host/Kconfig
> @@ -132,6 +132,19 @@ config SCSI_UFS_VARIABLE_SG_ENTRY_SIZE
>  	bool
>  	default y if SCSI_UFS_EXYNOS && SCSI_UFS_CRYPTO
> =20
> +config SCSI_UFS_SPACEMIT
> +	tristate "SpacemiT UFS controller driver"
> +	depends on SCSI_UFSHCD_PLATFORM && (ARCH_SPACEMIT || COMPILE_TEST)
> +	depends on RESET_CONTROLLER

This is not a reset controller driver, please drop the dependency.

regards
Philipp
