Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265072;
	b=V6dVW2kMZB9Su97OPQMEITfEkC3jUFrfGjlhIkRRDcgRzS4Kwftjvk+3WFU/Pa3s//hq
	 sZ9HCnoy+DhRgV4qjBF9e7sUgyiia6J53Huz6dJO5BiPLwc5+v4Nvly/0exVloA2aE62Z
	 GTK/Rye82OM5haqxPQzSpIwmxT/TnZ6daLftv7duC18WxxM1s6TTyKpyMQ8++zrdbeZcW
	 bUIu2IQCX0jEGQPEfeNMKUUODs7sKczZG+eAyl9Dod8/zrkMBskz7+MdV/yXVg73vMpHO
	 qKw+fyuL1RgrdXqJ+aYYfskyH8paXo3NRPjTxFCTFazhub3snuYRaRGJiRqvAdj5TcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
	b=2XnnduFzw+uSwupCS19zTWTfyAr9e1M/22/DuJMro6BRPeNkS3TlVF6rikpn6PnTd7/C
	 AcDBGukQSSxZKHCd0NBaCxjHi/Nc8wTLf+rHd8t2a3vhtXNlrWzT4mLoU7JUAHtp5Et7b
	 05fE4kleFXIpGcUofF6XYU2Y2JMlfkA/Hhi3WBGDImj+l+ZVHyL6jJGWiWUXC/orATb7g
	 A5LDXrZA6BpVfs5RrN7SycT7bvihLkT1P1kcXDRQJQziHTXN/CVOR9rKrRjW/+LIxVOGZ
	 gigl+vCjC6OBEgmPMyCLbG0P7RPAti0Z+ACMFpOG/v+5INkMhGYOz2jMqFMwB7fmo6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJYwYUw5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IOx+4MUM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C5C606A31D
	for <spacemit@lists.linux.dev>; Mon, 14 Dec 2026 16:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJYwYUw5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IOx+4MUM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB18D1745410
	for <spacemit@lists.linux.dev>; Mon, 14 Dec 2026 16:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=; b=IJYwYUw540k0pVnm
	oIJBxcR5LYvFnjFob+Qcy45B66FsqxtC2mOIYv1qNeiRrGhx4eQ0Wy1AmWdTVxWw
	pEDi389dsNwe2kZBztvfUwnF95ricI/liOjsvqtLGZGDcT0ceY4KmDWmAOH0ECbc
	QU6QcoVuhWtJTep39rWN9k/qJhYeyxnxGgxUEuSyCrK88Z2/rzRlNA6prb7DBHs4
	9aBSvv68U9KeX0NyY8+wBBb/54VSzzAlMXQdqw13vut9jj1ZvClc0BAinjgnIBMb
	0dNThXQpO1b8XWkBeq2fdzC5VuJRJBqBAznkXBupoBFQpi0PkfuhL8md0IqEgL7B
	oiz6eQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gs7uy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Mon, 14 Dec 2026 16:17:51 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f040c6e0ceso32395725ad.1
        for <spacemit@lists.linux.dev>; Mon, 14 Dec 2026 08:17:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265071; cv=none;
        d=google.com; s=arc-20260327;
        b=Oc1TtmCqS55hGeBWqcjIq7QyAQKlnRE2svO2k6hwCj8UXmSGtBFcE+iMP2xODmw+uk
         s9xUkiqe1iDKXPCAnN2VQ62aGngvlQ7Q446N/rBkv3RGgNvKf78pv+FNYPPc+11OIwJ/
         Rj/BDhV22Gc+4RoDsxEcQV11LKqN1K5FnegpgUgBAQ5LIId8zUz3TB4lfe8Tr8wkD0ms
         JrnCPQgBysfxsjAvnwojtGQ9pL1Ye4SZDRVC/TPd5ke6ZYEnaW970pw1PV4G8Tlv/f7F
         KhLl/j1bxYVjKPjl0mJ7JeC0zp5zArnfs7WrEjNx+iyWJIfi6+cBKT4IAY3xbyhZM2HA
         i8xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        fh=nftvIEOf3LQ52RUlG226MqFKdhmwcPnGIJylsO2jCCs=;
        b=E3Obz1bifbP0YO7pmzrIG8vIQdbrWF/4xMOFc6k0+qfrmHgoVCyXpdo+7UM37mipQY
         vSuZKEEzkGrGsUBIyzTtlCRoVSre9ZAMuHMULHaUe3sgVVORiXJwE3wr75dzjBxLjs8P
         0gQgTLLMJng1GseUjH6EWmH6XvZtn0fD/s5iYaLl/3C4FNH/zChisoW8pmDH7QezUFG4
         JkalBQCBeFqltoya9gzyxjLH9jjlIlVn9TogGON5As3VYVrrkE7o31sgyNt7N2uy8r/Z
         evE/bF7RiMbEdY52YZhKp/ymmNkamgj6xgw6NEVXfb+yTQgo3yRwyYGfB3LRv4ybSHRv
         mrMA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265071; x=1797869871; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        b=IOx+4MUMvzRhVHbSwIuSYS9E6ZkXLh5nyo3w3QxkMFcwHkfiYabZNN9w1PfyFg/FbU
         rsEsNtK30s0vF0Tfs4jfGDY5DeDy3MYV2SawrZRRe8N6Or+aCbUEKZsIaY1dX+yHaTvI
         P/rwzRGoI5a5/U+RnUByTcLqRju8Ois5yucOM0PNEjZhcCXPkjkCnOW+CdCES+RmZAIA
         4xVrv5ljFdmx25XXKQLijoa4bFTkGZYWa2Jt73r7mFlOUCiuN2/MhpcDxLNaK/T5Xjur
         2HkQY7hYw82k0KtxQ6udn3C44wIECG+Z5LnVSqXPhQ6TFca3XVB1r2VWbm/ivKFpuFCV
         D/Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265071; x=1797869871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CL2vt57lASRvC/Y1E4qOfrhqB9+oZ7L/7ng3RFleucE=;
        b=sJakPfxghd+RKlm9VSPo2Q9nTUVHwaSj0kcFk+oZLegdT+xonJ8WujOuTAlnWDaDHy
         PCILjQ8dFrvdRXhbWUnipXy2mQufqh6+dHKp54xkOw+dRT1zulS6WLYFafVYXTFfZ1yC
         jVLDhQKR4jf9zFx1tpeoYMVzL5nSQ75LRhm2boAvWnr/jGLYkFjPnP5m2TR5DcTbW/iC
         2S2bHPlbKukic0SVJ420lFjG4ZdgwGOKGtrdaP5B3c9eYaMrNlpE8kfVE+hxsVwgnAgS
         lNMARxC2ohmnH1USWcXsyRbL+83+HEi2cMutRkwAMBocKUxQGm58zCK9+VARq0XeNfrj
         7NOQ==
X-Forwarded-Encrypted: i=1; AL+hErFui1FBfDqOkyczL2bOGqVE5kseHYTQZWLG4WM/STB8V2NBaQ73My6Ck+MoQ7pSTK3VvPXYicHMKQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0WT9LY9cWNaXshIqQg8Dy6d5P8aNTkPO/0DcTuPYhTcrJSkBB
	Oxv92+zmChrG2q3YiDv7ltdkxYz3c67jbCOlD+9p5bDGwdDymSQWDq+dZlHqLy2e4pUF/tkFFNh
	BVCt3EjJYNmIaMfS7hdvSf2MmLLHFNCHilS4FwtlOXHH2W5IHJ5kdCXaM8fPbkUvl/GG+ivQXbQ
	HtPgbmJVIlRpWlUpElJWoeQoYjXNyq6GtUvIf0
X-Gm-Gg: AZFdTZf1cdgPpPMSvwc4QUffRKfLy1l044qYm++NfRMKd1FrkZg4Aam89gt2zi6GWB8
	RSaqXljpKDvmdecsMuvWGuU2hfQuAR7rz4kcDVC/xtLGQU5bqjLFsSxaKWXBB0f2iKNp66EwbMR
	6FdmeOeyJ5ySrOYqMBXjeNIybFGzKY28qfpN5PCgvehyKG5TgKV7IBw2F6vfy0w8Qn9PLU
X-Received: by 2002:a17:902:e94e:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f49f519268mr54055345ad.17.1797265070725;
        Mon, 14 Dec 2026 08:17:50 -0800 (PST)
X-Received: by 2002:a17:902:e94e:b0:2f1:95c8:a70c with SMTP id
 d9443c01a7336-2f49f519268mr54055045ad.17.1797265070255; Mon, 14 Dec 2026
 08:17:50 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org>
In-Reply-To: <20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:38 +0100
X-Gm-Features: Aa3M54pjT2shMlVV2I9A9q3GcFPibFfU1Rh9F_1RGyZaZCBKoACxKJEUozYoZMM
Message-ID: <CAPx+jO81et-Mz7pOQor0MDKDEDQqLzkFHQooHDhZU_PHtqFpyQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] mmc: spacemit: Introduce tx delay DT property
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Long Wan <long.wan@linux.spacemit.com>, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX/EIkZRD+DDJF
 EhvdTDFG80BYEAsoV7+F/CTgxLR5bgWv68e3GH0QDvOUCOyzNyuf09YPKZVH/tSTeYCED51/Fz+
 imcyLbWiYa446YY5pFpTbzdJ4XOP44ietJdCf7I4tnPyutJ5DMMyjf7ckqZkZQdtjRWU5FBEouf
 bJqskE0VM0gdjZUq4cjtiotjQTslqH+6cmyPTUiM0P9PUCOvDwKT9AXMtrp6HAsOVSUoE0MEE1s
 Xekrj5sbuXXDjlw/1VspcT8VGwJ63gO/MlzuBPyE0lyyoN6FCHJLff1H7hGKSIlMOoqhsQ1wMMS
 fALuFYSbUp6Ec+G3WAYRoucrWNT91qMQexzhwJv5+vJkKeAOlcG/oa6sZ+bXdRa8Srhv6cf14hk
 VRZpy6ERPhbIr373hwwt0Yy9hfe/zznRcUhjTQd7EZ5dE1DHKmH+8CwS2p8W+lZSLSN1HUivD3b
 tb35OVsD2JBl8myp9mw==
X-Proofpoint-GUID: _B8b3v5s084Mi_FC2h-7eVfOOad7q_7B
X-Proofpoint-ORIG-GUID: _B8b3v5s084Mi_FC2h-7eVfOOad7q_7B
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b2016af cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=3A7IWNpJ4ZjO_9sgaSIA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXyh80bUv/Ljln
 Dw7qEj7lJZa6Lc6d4Eu8VtsJNCJACufufzlw3fXiwyVh4b6lLM70GHxLvMDBosZ5TLhaGBju8A+
 lZiLn0HeZodTBq/tLGG+LNh6IIR/zAk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Thu, Nov 26, 2026 at 12:04=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> In this series, we try to introduce a tx delay property for SpacemiT
> SDHCI driver, which used to configure the step count of TX delay line,
> it is needed due to varous hardware layout has different tuning settings.
>
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
> Changes in v2:
> - drop the idea of introducing a vendor clock-frequency property
> - use type of uint8 for tx delay property, and adjust code accordingly
> - collect ACK tag
> - Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-dts-v1-0-4e79=
09cf4233@kernel.org
>
> ---
> Long Wan (2):
>       dt-bindings: mmc: spacemit,sdhci: Add tx delay property
>       mmc: sdhci-of-k1: Add TX tuning parameter
>
>  .../devicetree/bindings/mmc/spacemit,sdhci.yaml     |  9 +++++++++
>  drivers/mmc/host/sdhci-of-k1.c                      | 21 +++++++++++++++=
++++--
>  2 files changed, 28 insertions(+), 2 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20260901-07-k3-sdhci-dts-579b17b1e205
>
> Best regards,
> --
> Yixun Lan <dlan@kernel.org>
>

The series applied for next, thanks!

Kind regards
Uffe
