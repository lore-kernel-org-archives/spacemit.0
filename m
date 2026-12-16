Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435536;
	b=Scpk7aFPPm7taB01OZDTdnJfyzczvlnVPCoVjuzu9e8c3fJpFI4IFQVZvw/SMtk91sjZ
	 bwB736TgMXcO33kHTDhBoK2EAS1M1CQRi0ZmEY+Sux0GuPQ3mS+F3UoTuKEKLAiONr9LA
	 ckbUNLK4e7LxjcZ3ejz9RrTgF6coXGnLT1loLGAY8XwdtS8wOHp+kZMSyencVEvvuVqSE
	 uFCz3r0/+uHgJk8EbGEUv6l3EfoxTRcBYBrQFUUVhYH2VasOswOTfHffeyS3tI0gbVvPQ
	 9tCyPlTwAau2KXquYU31H/2fA6XlVUdRwdQABCDycElXhwPjyuAknZIk7IKDxInEraQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435536;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=Zmvnehg2vuR8lXdY5KdoLV4cNrUglo4XVgzdSGvkPfE=;
	b=5fTkZDo234iOuVieD8emmmvhykXPHfYqVnlmHQixBRG5P8zwvkdDsmmPLJl8Qp29SVwx
	 TTv7/9mZ70H8lgrDlPUOhgryPzYBFnOt1fowmYLcLz6rHltxgqCqse3L/72rCLnkHP9vF
	 Na7QcY7ark0fahp/VJgI4zvn6uF2klB3Y6lxkDeXeOm7vWEKkWctA/fq+5aNzJ6RLhBFy
	 45cCqzAkp1P7mbRyqcfFnSTPxh6MMVqMrzfoA5b5rF7iqDBY+/C0tVvUY9omvqyIsxAuC
	 zXFxhsQiT3VWBtNN2ev90H0BsdOCWK0vV5PzTMZ9f/LaKUtbcA1S/z8iqIBsCiDIkqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Z0c+V7lz;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C0A606A331
	for <spacemit@lists.linux.dev>; Wed, 16 Dec 2026 15:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C0A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Z0c+V7lz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jqJ3n4gV6zMlNH;
	Wed, 16 Dec 2026 16:38:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797435526;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zmvnehg2vuR8lXdY5KdoLV4cNrUglo4XVgzdSGvkPfE=;
	b=Z0c+V7lzvq702rDiHLPfGHfVVVuJG5KVNAZfrc5AviV0HbykJWFFoHBbfGYYA5DCY/lJtm
	4e9vZRAB4VMpHcTThD8zqNY7MzCPmUCgRPEWv7XeUoE2W17caDNhdy7+zdrz05xrdmrqLo
	5TjvMQNiYZNpRmKCagnWNiBPT9F+nzOF/KVFh5ZawdcO+QTcuNklvkaFXOA4vnkGMbwiR7
	4jkNryyCkXfhOYJAwskhxSgUBkPTlB8Cnheb2pTSmMAr5DtJzAnFwmaDmqM3754w/9k0VQ
	EWDRgGhkxVbL4glTs81Qdc+aH2CohKFP5x5UhVdoEpWxKlPfqyZa22OU7V29yw==
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 23:38:32 +0800
Message-Id: <DNM9PN6PE2U7.2XGGC56BOPN3U@mailbox.org>
Cc: <linux-pm@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Chuan Liu" <chuan.liu@amlogic.com>, "Shuwei Wu"
 <shuwei.wu@mailbox.org>, "Viresh Kumar" <vireshk@kernel.org>, "Nishanth
 Menon" <nm@ti.com>, "Stephen Boyd" <sboyd@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Viresh Kumar" <viresh.kumar@linaro.org>, "Yixun Lan"
 <dlan@kernel.org>, "Troy Mitchell" <troy.mitchell@linux.spacemit.com>,
 "Aurelien Jarno" <aurelien@aurel32.net>
X-Mailer: aerc 0.21.0
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
 <3171e457-051e-4d7c-821f-54224ca33a10@amlogic.com>
In-Reply-To: <3171e457-051e-4d7c-821f-54224ca33a10@amlogic.com>
X-MBO-RS-ID: 939b13d7808b662be05
X-MBO-RS-META: g4mwyop4c6z6oue3bpio4hcmtswrhs7r

Hi Chuan,

Thanks for the review.

On Wed Dec 16, 2026 at 10:22 PM CST, Chuan Liu wrote:
> Hi Shuwei,
>
> On 12/15/2026 8:24 PM, Shuwei Wu wrote:
>> Add a sync_initial_opp flag for platforms where multiple policies
>> share a regulator. When set, apply each policy's initial OPP before
>> calling cpufreq_register_driver().
>>=20
>> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
>> ---
>>   drivers/cpufreq/cpufreq-dt.c | 13 +++++++++++++
>>   drivers/cpufreq/cpufreq-dt.h |  1 +
>>   2 files changed, 14 insertions(+)
>>=20
>> diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
>> index eb15650f99bf..f4a861bc88dd 100644
>> --- a/drivers/cpufreq/cpufreq-dt.c
>> +++ b/drivers/cpufreq/cpufreq-dt.c
>> @@ -280,6 +280,7 @@ static void dt_cpufreq_release(void)
>>   static int dt_cpufreq_probe(struct platform_device *pdev)
>>   {
>>   	struct cpufreq_dt_platform_data *data =3D dev_get_platdata(&pdev->dev=
);
>> +	struct private_data *priv;
>>   	int ret, cpu;
>>  =20
>>   	/* Request resources early so we can return in case of -EPROBE_DEFER =
*/
>> @@ -293,6 +294,18 @@ static int dt_cpufreq_probe(struct platform_device =
*pdev)
>>   		if (data->have_governor_per_policy)
>>   			dt_cpufreq_driver.flags |=3D CPUFREQ_HAVE_GOVERNOR_PER_POLICY;
>>  =20
>> +		if (data->sync_initial_opp) {
>> +			list_for_each_entry(priv, &priv_list, node) {
>> +				ret =3D dev_pm_opp_sync(priv->cpu_dev);
>
> I think there is still a potential issue when the clusters have=20
> different initial OPPs.
>
> For example, suppose two clusters share a regulator, but their initial=20
> voltage requirements are different:
>    - Cluster0 requires 0.9V.
>    - Cluster1 requires 1.0V.
>
> If dev_pm_opp_sync() is called for Cluster0 first, the shared regulator=
=20
> may be lowered to 0.9V before Cluster1 has registered its voltage=20
> constraint. Cluster1 is still running at its initial frequency and=20
> requires 1.0V, so this can still cause an undervoltage condition.
>
> The current implementation synchronizes the initial OPPs sequentially,=20
> so it does not seem to protect against this case.
>
> I think we need to ensure that the voltage requirements of all clusters=
=20
> sharing a regulator are accounted for before applying any individual OPP=
=20
> that could lower the shared voltage. This is exactly the problem we are=
=20
> currently facing and trying to solve in Amlogic [1].
>
> [1]=20
> https://github.com/chuan-aml/linux/blob/61a0f014f33ca73ec77737c13891f5f45=
1b870ba/drivers/cpufreq/amlogic-cpufreq.c#L467

In my tests, both clusters ran at 1.6GHz from boot and the regulator
voltage is 1.05V.

This caused me overlook the edge cases that the API should account for.
I will collect feedback form the other reviewers, and address it in the
next version.

>
>> +				if (ret) {
>> +					dev_err(priv->cpu_dev,
>> +						"failed to sync initial OPP: %d\n",
>> +						ret);
>> +					goto err;
>> +				}
>> +			}
>> +		}
>> +
>>   		dt_cpufreq_driver.resume =3D data->resume;
>>   		if (data->suspend)
>>   			dt_cpufreq_driver.suspend =3D data->suspend;
>> diff --git a/drivers/cpufreq/cpufreq-dt.h b/drivers/cpufreq/cpufreq-dt.h
>> index fc1889aeb4f1..e926298520fa 100644
>> --- a/drivers/cpufreq/cpufreq-dt.h
>> +++ b/drivers/cpufreq/cpufreq-dt.h
>> @@ -13,6 +13,7 @@ struct cpufreq_policy;
>>  =20
>>   struct cpufreq_dt_platform_data {
>>   	bool have_governor_per_policy;
>> +	bool sync_initial_opp;
>>  =20
>>   	unsigned int	(*get_intermediate)(struct cpufreq_policy *policy,
>>   					    unsigned int index);
>>=20

--=20
Best regards,
Shuwei Wu
