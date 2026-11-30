Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018699;
	b=AyWb8eTr69JZMvi5CNfoL7ciE9dKDHN3S+/PIzXQ8O5hqcIVtzZeOohYJKTBfdb1SXWW
	 3oQpgrW34AmD+Qa5wFK5luXRyhL68q9Zm0qMeXalbYooPkvb86oBWeqp7tirhrUAvOd9D
	 RhKGqH0RydHtBJT0mZgoI0EvbXAJjQh5o3JhFOp5Nfc9KENPbewWAjfU3sbXHIbA2CDGS
	 v8oSb4S9Id9LPNtj+LDFia2gL1GvwnXkmZzuGJ600Q+KDpL7wpbH/K/8h0nX37f1L5Wrw
	 jZlrPT0Ex+QhjBb9TaiRWWMeyA9DdCL3Degw+axq0pNcMO3uRTR914cabcyrZcPLF8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018699;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=/PJYtZT35X2A4VSvcXzyKkScaAlFW3mX+SQSD5MP5GY=;
	b=o/9CwiOXxakWocNavBvYxDVDl0TH71wKCd1qBMUhFlK4eE56vjziDd4Oma686t+qsjoa
	 dvGBHbdquWlEY7oqcWMM+N2oz7NV0SisesHopTAXE0UTt3G0yMT1leIROdAxBXM7TenU8
	 XtVBEBRh9jnpvC/1n6xGastfJeCt6WtpNO7tgDxo4MIJWar6KWtHTg5eJOXqECfgSt7++
	 ZZcsFa2Rp3e7Tr6kP02LlbrQ2ahp4RAUIqhMnQZsKWSo3hHR+z+nRIRUyHjC4GDGG3piD
	 YBwqspdYenxgOvTTU2WTDRr6w3dbKUR6GKlYn4VpCliVCmVpfJV/+FtUiEA4YPGb37w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=HtGpAtGh;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7456606A31C
	for <spacemit@lists.linux.dev>; Mon, 30 Nov 2026 06:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7456606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=HtGpAtGh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796018667;
	bh=/PJYtZT35X2A4VSvcXzyKkScaAlFW3mX+SQSD5MP5GY=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=HtGpAtGhFfM7KtyU8b1Stnp/qJVSfNHNToG8aV5vLBsAuFfkdJ0fGIPKg3niUtKJq
	 3pnXU0w6OVaMXiJRJSpjkSen1er/5CBVLUB68KAwe4iB9LAKluWsGImHks4DCEXmNL
	 Ml90LrXcNyUtnzl+iFKTvxLyjpqi+2VTVcNkD3rA=
X-QQ-mid: esmtpgz10t1796018661tc29c0f7d
X-QQ-Originating-IP: MIdaaVrmy6b+gkk5cH00rMBq/RkTZtt0rG5QimJsB2k=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 14:04:19 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9480121168499038177
EX-QQ-RecipientCnt: 18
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
 boundary=7496ccfc4053a080e3f81dcb0102ee7034667754afef990a28739895266a;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 06:04:18 +0000
Message-Id: <DN8BH95I9G6U.17LCLAR9QRLPS@linux.spacemit.com>
Cc: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <dlan@kernel.org>, <troy.mitchell@linux.spacemit.com>, <me@ziyao.cc>,
 <aurelien@aurel32.net>, <pjw@kernel.org>, <palmer@dabbelt.com>,
 <aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <p.zabel@pengutronix.de>,
 <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4 2/3] nvmem: Add read-only SpacemiT K3 eFuse support
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Jiayu Du" <duge1256@gmail.com>, <srini@kernel.org>
X-Mailer: aerc 0.21.0-reader-ipc4
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-3-duge1256@gmail.com>
In-Reply-To: <20261129144250.3212056-3-duge1256@gmail.com>
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MvTK+AXQ7a4FDClF3bI6pctinga0cTb6EMIfXy0TbiAwJkMMsQ0zrfDv
	Q/EL33YFo5lOsnZ0IYS3bgyQ1vwzldC556omKYqsRwH7uv1sHZNXHcHfVw6mpymuJTwsKR4
	NFCujTEFeibuGgUGhWfrQSHM7IXgwRlnNBN/1sOiyDuznmsN4E11jDBBiw0s2PXQxGuDsw/
	WzNZj8Km6g1yxi6UnPhBAL5AkJJB76LP0Fc+Q9w0qIdMFAq6a/SGFdzBzEAC9l1D9itFKkN
	CNv52dlyenom8f0+EDM/JHVGiDOX/dtjZ+0TuoDMpjfEoASI6L8oslSly4snKj7SGSejL5U
	4eN93caMw/0yAIFP5SJE+HnmLUiyt896EzFMMaKFkcrKgvM+4DFcfuSY9b+n045xAt0QD3/
	tflS7RBY6NehnkG/27xmmEJRPaf+ukPUXtTla6kGaYmtzmCiFGQnCyWcGFLiFBkwpuUlqQ1
	pSxA5WXgjDl+5lWHatEZU7zbbs8fOF6WjgCNjXWtKNXKSpGCHl73IvzlMqfl/VBLzoJJ0e4
	qnBxnMw4BgsEGlTPaLTxD5yuRpyoi7dgWe6nFUQa0FIfDdSStlmP43692jkkqhqSgwZDD5r
	gb8Z/U8l1Uz5sjKlxrhDFw/pOqmn/LOCmMAJ9FEVSkcay2DM5UFfllgj4nxQII6w+bEmLeF
	JDW8riD3QeNMJ+Dz5i4k2/hr8BrBZA4oBzGgKQBOd95rcMFp6pXTvDGlWZ78FVG+xAG6Mrs
	107CY6yvqwfO9J9tORyLe4w8qFgKPE/qVJRFCc6He1Rov7INZeULpeNkT1yUo8eDJpe2eIF
	gbZzNCThtVzDCwi4IoelW9c2d2W01RE1Adi4wKpb3NjE7mMAlgQhVSlhANlbzo4QcxJqD7a
	H/aG15jAWX7hh2LA68VfmmGVt61/jcAQnO4As91ySeqbgY9SMTFlzmvvr/tRJTVbJvQN7As
	FDwUpzCpzH+W4xOtTbpxUR/6YZyfGG/efDOD+Or3oPGmrP2QdPXaEXF3q7gvMfRQc05jZxM
	JeA/vufkyRS2HlFtjjfNEPjk3de+VLxKxsT6Jpkl3nf9qtDum7pVkyZDw5Y2vHek5F+KXgE
	rEuL8Vxp3R/v1LTv+Qf5P0=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

--7496ccfc4053a080e3f81dcb0102ee7034667754afef990a28739895266a
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 2:42 PM GMT, Jiayu Du wrote:
> Add read-only NVMEM access to bank 0 and bank 7 of the SpacemiT K3 eFuse
> controller. These banks contain temperature calibration parameters and
> other configuration data.
>
> Banks 1 and 2 contain the root key and SSK. Keep them outside the
> readable NVMEM ranges.
>
> Reload the shadows during probe and cache the data for subsequent reads.
> Use a 512-byte NVMEM space with bank-based offsets and keepouts for the
> other banks.
>
> Signed-off-by: Jiayu Du <duge1256@gmail.com>
> Tested-by: Aurelien Jarno <aurelien@aurel32.net>
Tested on CoM260 with both the vendor firmware and a build that skips the
eFuse reload; nvmem contents match the shadow registers

Tested-by: Troy Mitchell <troy.mitchell@linux.spacemit.com> # CoM260
Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>

--=20
Troy Mitchell


--7496ccfc4053a080e3f81dcb0102ee7034667754afef990a28739895266a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaw0R4iEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC+YCQD/eJOSsKvZxk5b
ecMKd8tnlNqPnhCINaKNmzHPD2LUo9kBAMorhOzrUyHJfRdEWWkmyclAoIgE0Dhs
27wYiSSOYlII
=IdJr
-----END PGP SIGNATURE-----

--7496ccfc4053a080e3f81dcb0102ee7034667754afef990a28739895266a--
