Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363584;
	b=VN0ZyNACFJHaUus5MY7cfb425CTXfEJfO3Z3U2xKnJQBM2lmlbiHnKqDtC73utf5aYeP
	 j/qRm7PvXtUs1QnLjKOURyYMMB3CyRfKs5oBcsqB3894/pcFTxki+6Dcuu/wp0Hx7wLxC
	 hhCLXHiya2RZC3GehNK0Zq5F9VCeVevE+eihaLVwjm2CrZl+X8H6kjmzYnHKsKEd6OC4w
	 cuRHXBhxd1oLwcwpWdMFguKjf86vx2oNCFdl69YCrDoT3UmOZI/zWsoSpId+uTMggXs6U
	 CYbnjNWw5eyLObDa8sNZQo22O3CBovEC8pbDqfYLfHnumU+nHnQE4+m2FxUqn1JT3eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363584;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=3ZCiF3aeo/VtnUY4++QXd8bch07d+zFmp1xtu10LGEQ=;
	b=IuiLCUIqd9We4+uhutFJnkbvSW20cT74N2AJPK/cigJx1HTT5r9QGndGMVoS1+K+nl8J
	 G6iqOeZdVNkQmm6W8XF8HBzyPZzKLO5dhrlhFBBU9yNRDkzr14dTBuJV39wHdtBbtFLli
	 ZKF2yUNLOYu9sGAHhcwXmh/FtAkdXaGL0ukzuIqNloS/zgLVKQRsJWtjZGVCDmWeKheMX
	 ShHUMO6tekQmWYuAQw51cx5Tmvl+AsIFZq3ulK/gQL5NeSaw0MoSYi5UhO4DNUaeapMeo
	 M0qcYDm2Y7bmYB6mQsR6CLBxvyfPNKyKENGElmXq9zrLHfthlY5NwEoErlVlcjQGsmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=GfvayfR0;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EC9606A322
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 05:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67EC9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=GfvayfR0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796363518;
	bh=3ZCiF3aeo/VtnUY4++QXd8bch07d+zFmp1xtu10LGEQ=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=GfvayfR0Oh2Uki54CTkmv8ACVpO+DOl3DSj3SDesZxwzZINHw3tPl2sNqAvI5m98w
	 XlRMbMDjJMC1S1BKw2796wpZ/ZY0Of9AnA8rZItNj4VKiZwvQxkTO3ExavyOBlxwma
	 3jql6wtObVzRW7mM359IC99iGxEOqJjQ5LtVncnA=
X-QQ-mid: zesmtpgz4t1796363516t6952531c
X-QQ-Originating-IP: /c27nn0+7eIH3FC0LwZiUjuuA22jjSy38VG4la8FalU=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 13:51:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14384927089775533966
EX-QQ-RecipientCnt: 13
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 05:51:53 +0000
Message-Id: <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
Cc: "Yixun Lan" <dlan@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>, "Paul
 Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Troy
 Mitchell" <troy.mitchell@linux.spacemit.com>, "Icenowy Zheng"
 <uwu@icenowy.me>, <linux-pm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via
 device link
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Ulf Hansson" <ulf.hansson@oss.qualcomm.com>
In-Reply-To: <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org> <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NyPaQtJYQgeoCXeIAm6U7UINnbF/W7kAjpJZsdBFeGCnMdG4p4eki+2v
	QfzZIIPhAL8t4+ichNz1PsCAe9UHXA5P3T62Hq6H9vh9TUPTt1utgmr4gYnKBKZBv7wvAeD
	cvNstuLNJv8yOqjWtmzkDCcw9+RDAGAPimfV/u55o18Y0N4YGnOeui/S1OC10gmY95UOGmD
	E1RYrzdGfmG3J6iCLE1odf4YDsUmkFBqVAmyoFMg2rhoC27ytx0dMlM6J/fJYdlV3bZblgA
	bk+7I4yPR/we2/jse+ynRBQLperN+sd8Pf+Ue03gw/tmrXYOcRIPtF1L63JbgJnwUXjEZcX
	thI6H3kqQuQm4E1xAKwGbmh8bvh22KCxheHAfFY3pZ1Q1WkhrHYZuC2omB4lJvw7CdNlbDk
	mCxALVSWoOSDsHlROS4V5QdJrAQZUv/4CFHnAOPcpFGrQhIye4XLuaN9vaVwnAfq92aRd6s
	OCqyedizxdU3reLYrIUUG2cwgI/wQ2d+vELAvK1qOlk+4fv+xh4ZbFg7U0v1vXyolNYOugJ
	WlW4CyMrZ+QVXe16ElG8l8jzmSUyuNcHOpdJ+Zvd0zVyNFHuxY/+zL6u47o56Pt6YZjxJ6k
	UJFreC9VTIzIRCMfhpw/WomZItVCXP2XNMnqKG/zGFpiaK8IhYP1C4JPMSkjLdHxt1ZkCmn
	4tLGVi+tjvXIh57t+mCo/nq2tDAgwVNc0LUxiPqjRkpvOy6p3Tv4SKmD8BNiE+GZuiw/DET
	HlPWxnEN61fQndKKnXjZOvzR3ZITYEnkhSH/IjqhaNCYHBEmlofWFocOqQFpz2V8oP4hMNl
	3sxZOt3o9PzOShow0uuWhznmTS/B6DdGzaBKeAwEKuEXGCbqYYoDJu7D8lrOTQ5EzkV1u4K
	nmdT5Os/WY396jK2wnYF3eORrSEpDDotsz4nyyhmFGsQ2P2x0wgqUtSmFuo3RN79q56AkVs
	qMGjnEgHHTCGYzmeZsYrIPsRLRUAuaEBmhOrXmofnMjfdOiM1bRB3U7VI7Ixbeuzsh4Cr4N
	8fZHN74swsN1Y441GeF6HnSvpBJ5BS74fr5qjRsVXiQJiKtrb4jvf0PSQtLLTl2sa+7/Lum
	w==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

--5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Ulf,

On Wed, 2 Dec 2026 17:09:44 +0100, Ulf Hansson wrote:
> > +       device_link_add(dev, &pd->dev, DL_FLAG_AUTOREMOVE_CONSUMER);
>
> To properly track the consumer, we need to use base_dev instead of
> dev, as dev may be the virtual device that is created when attaching
> by genpd_dev_pm_attach_by_id().

base_dev makes sense, but the consumer is then unbound from
device_del(&pd->dev) in of_genpd_del_provider(), under gpd_list_lock.
A consumer that is itself a genpd provider takes that lock again in its
remove, e.g. imx8m_blk_ctrl_remove() (disp_blk_ctrl consumes
pgc_dispmix on imx8mm), so unbinding imx-pgc deadlocks.

The return value of device_link_add() is also ignored.

--=20
Troy Mitchell

--5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaxJU+SEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC9lcAD/ddN7La8vYHMI
5qNY1KQt5+6zJIBXqeW7/Jnyth0B+d4BAMMlfvVgoi24jS5jJmXIMXlPwGUpoXLN
i/DszRYJMkgM
=Z/x9
-----END PGP SIGNATURE-----

--5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f--
