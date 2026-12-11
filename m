Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002882;
	b=ysOmRoyy7KVw3/n6OqWj1O7u2qBQSOBh/H1x/FQPsv+trB9GAOPr5rq12hAXdddZeKVS
	 VwsDJRJomDXJpyxIPvj9BWqpvfsCCvL+MldLZGiP6i0frGYEiMWpa/RIDM5eOiUJElfUX
	 C0/99KBvjKZZRYhewYFdqncTffSGV/KGsWbs4Rvi74jmA+Vg6ZlC4W/HNavu5eOYvSlsn
	 B7vvzTM1hLJGpg3zwvVz1DP4Vq9UMwF1iVMhzSdU893/Eq8R8srfTzIJtXmF+3RrI5Hb7
	 6xkCxugnXxmWHTW4TffKsDl1otiouFS56aJ+dKP8Nco+UFgfF/3GJHnS5Ykk6LYMQGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002882;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
	b=xC+9v5ILb0+eOyZO1cgH/0xQB4qJ1BCuq5Rm/DulU/al8SYTK8srB/zb/HTGOwpCpZkp
	 P8CO+RSiegiDnvZna2rjst8emlpXnuS2KmJuHQv2h2F7rVAt31MbLYTu8llpJ0Llhz6ud
	 yIBAAAg1BhwUENOibaD4TghfM+ObzfnpA0/fheh32680JlpLLViuNVHGJ7KKDdLzuiHcG
	 pRO1+qhjg/lq+IUJDCUSSW7Rz10nFSUUsFKbmloqNVT2CkjnymFp2MsuedoBcnrlqEMfh
	 +G0PknPMOXyw4ABDsiKP3JRMb2wm9XTeQvgaeP+Nu52y6IItg8rtjFPef0wLLtUXuXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aKLO8gb3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUeRpX9N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D81606A31D
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 15:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aKLO8gb3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUeRpX9N
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvhsO2837556
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 15:28:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=; b=aKLO8gb3w7bvZ2VU
	kM+5PI+PieeG5mIFXweTxB8zKbo5UDQWcyaA6XCnf/WZWkL82/GasJ/2Uf4cFmMJ
	D64Q/W8xTAOeakpOHCIZyj32NVIbP+aPdFcs4lYahtmgaLaNWc2aq64i+bb/eQDh
	QDnygunavWQSn0VYL2c9oLyKtG5jFg5MCtouP0QxAUAsGglBAEsbMwoWr3PlwrdM
	xGooqIlcJUxBYhr0lFmyeNQ5a5GdpaC52YBSzyjjr7PhOOc2eBHUOgj5+P3TRNrW
	BhSy3nCWpSoycdYAWVU267XdhIiVpyXPrluQa+4VE5D9sbEIz/YYtb12bsC39MDh
	oLY26Q==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uuxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 15:28:01 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0e774882so650811241.3
        for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 07:28:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002880; cv=none;
        d=google.com; s=arc-20260327;
        b=saTBUKC4o1swK/O5PKcOkCc6svNKl1mzuhTYA14zbcbddNS/VgC/2244w1Mr1IOEbi
         KY4vQ0gI7fCp7eIpn68BuDkdVAVqZkveowLVBymfsjFLv4Y72lWxUEF1ble+8PjtT3Sh
         xk7+1C3xLsUuXU9rumsDt+5kecPi8SzzBvy2qeynNCZQUaiVcs9PptJWaEz6Bv2j36jc
         7Vxq3alUhSagxlybVHEOMAwPjMdl0BAXVOUOFnMj5kMsDEyXYDRxH6LDXYn6zfBtcqVE
         OoD+Mzcy7a/x4WzShXVTzh1gWEywdN/N4TQe2pkop5PyWBuyN6UboLPwkrgWdfrm1wGN
         GJXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        fh=UTH69hl3LY7ovBQk0/FLBkuWcYDhVvccNTChRQBS7Yw=;
        b=iOEXMyiNHlzdDIbmBJAzU4KQcRoNH48j+S1bbKcTqvQHAol3p8SL87KCPQZd4FaUVx
         j1n1o808L6yTNelLVAX7GpgEHSK5kFe/XsrebHsaxhuRlfWpgyyagoxPGpOSQs3R7yJE
         PxvuZqpjznO7ScBD69TCP5UX1+KAtiiIlnSS+R9IsKK/Zl7YENi/6jvnQVhQFxwp+WwM
         SbYasb9r6zTPmIH26ipd5pPr4BRwRJs8T6Hyz+/zsgkkeisHkiIjDm+1ttc9eMew/NUr
         OF5h/IaH6J30qf2zeD2XPa8qJoMqORXxIItqoNojm2MyWp8ixK9aXgZbV3ZS/Sfq1Izl
         uQQQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002880; x=1797607680; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        b=NUeRpX9NHaSt3XAPqwrqnWfYvFcVLeVn+gyieqKb2VbBEybmEo2Hsj8bxNMt6HWtzJ
         wbjaU1UOtro3KK8XkwU/I3xrQdKA7tlfXEqWGjeLLgMKHB4KfOEK8XFuNmV9WOxeXQDS
         X4MRlucpPEfgydtSBoD6b3ENgVYgEyfj8X6wAVl8yKRQ5UJ5pWJ8sLILdHcF7E0mAfhr
         WDYKM8AREdCz6MGbUyOdAcHnGKKNhOl7WsxSrmCBzKAunjETFo81BaqFl2GdMsg5FIM6
         JoOPqbyMu+F8mx23FtHzIVOfE/GH4CaVyK8BcUlGhILjJTYZGJtfusrCbFD7tay4gzUy
         nL7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002880; x=1797607680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        b=tdc8+ZCehCboJcd6NFS6Fm11WyckNVVAD7JL7mZeFIP3RlWQhoK082dJsOGTNoCy1D
         DbiVHzpyUs7Fd/H7Vr8EEPG/GKI1KJv4knx47/gEiTkoGqDR/s+3M56InqJMUyAFIzlU
         r/eQZtmyxu7M9UvgOOSDZdO1P90TM5Z2jzWMmVp+yy4PqUgzz7Dj8dXPKq4N2TmwOl07
         gZyBJzdgUtf2q+KeHINlvkkRe3zvur7Gel18duKiaA/Gj0r/6MiIYV5bJV+4FYPuFjZF
         r85bF8Mc/qiUOvTFHbX924UOmvQlKjMrxZVbUPhjugJUTrcnr9uOdOnbcNjbnDtFyPFx
         zUPg==
X-Forwarded-Encrypted: i=1; AL+hErEwUBvZ+46JQCIQ0VLLLgjBlvefF+9Fvh67sQTdkHmnRC0333p9qZYmtw/ZFxSiOmlxdpjTrR+3Hw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFcciFw3IaN7+wqyuJYy4JBeSKCGRJqcRTGJnONwJ9Wnw3oPnHw
	MXD18/xc3s3/mScj2fJ7wtvsbJ9jZ6pV8AdGbBvWny7VYEcUZGcvbABwiwjCP8QShV11+b8VNtk
	t+ghfhuD8adbw0IRoYHSCp7I8fR1Bkvn6XFvHS2saRkFoxE/eTgUlCbupIO/hoGxqApi7WMiQTf
	qFjFO6obGptVt/PEVtBgUky0HEBe3RE7oN+Hh/olspTz1o
X-Gm-Gg: AZFdTZerb8RuwvI/ciadx1Q42hcshy8LcjLpmSc/r6xAHNvQ8PeSbgqGk7ntYGfFn4k
	FsvaZwlvv800mpS5S7NvouZqL1L6MZHAdwIJFXZr7W/cMreTiS+jNKFFnXk3g+gSk9SotrulpXU
	JNlunn+0yeDpNIXTK4O2lEIWcy8T7pthRGsybRUaJpayvew+LlaR/BP+AykOv54iEhfT+m
X-Received: by 2002:a05:6102:91d:b0:7db:f6c:c550 with SMTP id ada2fe7eead31-7db732f4650mr2369805137.30.1797002880317;
        Fri, 11 Dec 2026 07:28:00 -0800 (PST)
X-Received: by 2002:a05:6102:91d:b0:7db:f6c:c550 with SMTP id
 ada2fe7eead31-7db732f4650mr2369776137.30.1797002879850; Fri, 11 Dec 2026
 07:27:59 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202-04-k3-pm-unlink-v1-1-44e1be19fff9@kernel.org>
In-Reply-To: <20261202-04-k3-pm-unlink-v1-1-44e1be19fff9@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:45 +0100
X-Gm-Features: Aa3M54po9aABrh4-OFEOcf2jgB1SAqqrrORnqnfJMz_dlb--KWMkYPCuyvwNfEo
Message-ID: <CAPx+jO8rW_9nTO=Xf6+UdUhsyQic3TtQesPiMw6N9QbjuQmE1A@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: spacemit: Suppress driver bind interface
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX6TXvdEXcNWCA
 1p+1Ort2HsNQTkvRS5/6ha8qR/Ufue7DjwUeT5LOeYSdd8+m0Mxr8P07TvAhLRxUnBLxI0OGa2u
 r2uRwnGUgsWf+/oNZF7HyDkOcPNmIgEPDN1a7LbJch0snSrTSXratyr6yTpzkalHWkl5YXooRkV
 Pa2e61ewFB202WMr5WKTk7sWCUDnf5mwb6UiR26YRlX+gZlWquN22bsY8lg/d201DQvV1xliZBD
 GzzLIOyEGX/kzKfmKZZJ6la1+MAKsC9XRXM2e5QMBgmC6cxn7P9zcDZ4pZ7drV3KSTs2nL1Wu53
 mOIZBo92BBT/IlrN9+HUoWCbw3vlXxksQchC39ox4N8NtvdH1GyJH5z6XkTmFb2NV675KQYFR/s
 CCcCRGlo8Py2gyBkjA91OCpXkwD1rN0BJ130FPykNIp8/RNzVsni0wZeoeAUV1G/XD05Vn1gWyh
 sl4t3tFUeITrMu0qDIQ==
X-Proofpoint-GUID: uol6Ghn25qhCmtsjJso8hdq6Bsl6Y7sM
X-Proofpoint-ORIG-GUID: uol6Ghn25qhCmtsjJso8hdq6Bsl6Y7sM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX4Nomq1Ev+4GH
 Iy58ttfqm3cb9cA6YxZX2svDSpnfNLulFOnn3b7jKFFKIYSqH2vN3JJabnEi0/8AZqEkDJy0Rbn
 TkSsaYC+Q4b8DZrcYuWf98VV8T6JOdk=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c1681 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=6GS0Gx379cQHF4yyJ1wA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Wed, Dec 2, 2026 at 10:25=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> Disable the unbind/bind interface for SpacemiT pmdomain driver, so
> the sysfs interface of
>  /sys/bus/auxiliary/drivers/spacemit_pm_domains/{bind,unbind}
> will not be exposed to user space. It will avoid a kernel oops when
> access pm_genpd_summary later if device detached.
>
> Signed-off-by: Yixun Lan <dlan@kernel.org>

Applied for next, thanks!

Kind regards
Uffe


> ---
> Per discussion in this thread[1], Suggested by maintainer to
> disable the bind interface.
>
> Link: https://patch.msgid.link/20261112-01-pm-device-link-v1-1-8932e08623=
78@kernel.org [1]
> ---
>  drivers/pmdomain/spacemit/spacemit-pm-domains.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/pmdomain/spacemit/spacemit-pm-domains.c b/drivers/pm=
domain/spacemit/spacemit-pm-domains.c
> index 9d77d3f4c182..8f3f9027b0df 100644
> --- a/drivers/pmdomain/spacemit/spacemit-pm-domains.c
> +++ b/drivers/pmdomain/spacemit/spacemit-pm-domains.c
> @@ -415,6 +415,9 @@ static struct auxiliary_driver spacemit_pm_domain_dri=
ver =3D {
>         .probe          =3D spacemit_pm_domain_probe,
>         .remove         =3D spacemit_pm_domain_remove,
>         .id_table       =3D spacemit_pm_domain_ids,
> +       .driver         =3D {
> +               .suppress_bind_attrs =3D true,
> +       }
>  };
>  module_auxiliary_driver(spacemit_pm_domain_driver);
>
>
> ---
> base-commit: 6d18e4c50cb03b45cd36e7dd837a503088a102d4
> change-id: 20261130-04-k3-pm-unlink-44399ed21004
>
> Best regards,
> --
> Yixun Lan <dlan@kernel.org>
>
