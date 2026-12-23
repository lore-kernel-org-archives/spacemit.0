Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798033826;
	b=Fb4KfqSKsP4GWk+nZUYyYUvZvdHSIv2cngipcwUHkRVO2m6XYRld1gBWom/MpKAYgtb3
	 bbqDAMoKRNvd1KRC2yZwr9ITT92vzcteWy7t466c+zE0ZEuefypxkvgkaOIv5BAt4tqVi
	 xQnZjn0FLQL87HVA/N6Y2trXIMqWIfJJanMTBhUtxtzSsA16KMm7ELgtf/rtRzIzgplDD
	 AwjP7r4wv/GrJVfww76V2Y72ReF8PeqyJ5LT5AiJF0TJSAZJ5AFISvKYIPK/bx6yHlx/j
	 wzZohAIH/wXQ084uq3iEDb3wJuxkPFC6bOlAUrzr2qNVzJEqnfGDQ5BdWBlEYzL9NtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033826;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VejRAqgw7rbX67s425SimxOEBT4tvTcZ4yZbClObG20=;
	b=mcuI9lHCGS9OjTbE5N6xrik6EDFOCdORQ/kJ+fjbTW++oBqCHB1NId13LRnYZbPs1fdV
	 hwG1Z18zxRlFGnO/dWIeYKpBqSJ48tXnDDVxrA+VC/c7o0p4u0H98vtb3wzCMNlDFPQdm
	 mG5l6ar1/0EnKgJWBR34PQlAwcNoEYNuAONlK9+EHQiG5g0jiG9HlTaQmf/YMdohiFbrL
	 b+3fNDHNq8iXut+39Yl3qNRef63e/HwrqJHSPP8OBDhInuAV6M0Y6w/lML/3gTCDICd1U
	 Sxe0KsTF1vn/l7mKrfzm8W/txHNpSMpcH8xPQW12qAWy+4Ex1UHZZE7yI2dgriuR8kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ESqMhvQQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.85
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013085.outbound.protection.outlook.com [52.103.14.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038B4606A31A
	for <spacemit@lists.linux.dev>; Wed, 23 Dec 2026 13:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 038B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ESqMhvQQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RoGAU+OPXynQUW0cFVjVsDV6Linb61GU4Evwucdt79V6LQLM6Tzpj0cCPY0FTg7l/UFCETZkZ6oiuTUXks/rgdfo3iZkqwT+2ngUMr8HIElT9/PrTB9SaUVVfVHNh/v3GtWQxx4pxkgApOkcYD9ERjxMxgm2A+vWaJ6mA88CzWSmIRPkvCvK+GjBibk8QkKd/EfeO70YBEELIODTCUaOoQVTca54S9AxnMkw5CfDzpHEJX7ks7DTruMPd71PowhzbrWVIUOKQiSrinXaNO84gGjWBUvDasipjngJ6Mmx6LN3frow25mHch52rJkJfBKqMIEVFm6izPhKTYK5vB0ZQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VejRAqgw7rbX67s425SimxOEBT4tvTcZ4yZbClObG20=;
 b=hjG9hHeS6mbk0hXvrKN5nU/rjdYMmHuo17CAgPYx/Jo97kn1DN9ZxecgPUGb4nUXPlIix+h7SRlk0ehPOPs7qZdtzldebCvCS8Rtse9mVjQUeGA6uQdcvXtqYjSybTOX/7fm9WgXlrkzJONVUgPRN2Zj+aetRq8Fd9GxRCb64mdQBVDdPaa3kJXDli5yH+1wuU4wLi9lxm49Yx8rgfe+XY2B8rkuPALr46DsTyRXHO2qRcuA2nfE8EZTbvwfQZBbCwlOuw6qpUhIFbp7idso4UXMfnh/bubDClLd8QvjgzQCo7Z6StHht78K9rfX1l15ui0SZsoYh9n9dwV+X7hFeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VejRAqgw7rbX67s425SimxOEBT4tvTcZ4yZbClObG20=;
 b=ESqMhvQQElvkDt0A0sGX3ZhwXZw+nzwIh0xTbwkfmkfX5x/QTVZH3Fgp3W2x+SRfJQ+DafFcKImMHPdpL3j97Q/x/BTAVm5XK8dkS7+GH1Kb1kNX+LHivvxLFAO4qJ28m9tEiFkt6zeYhUkumhsmtkx7/mO4LYGGCVNExB5YMkGfR6C6dfWZgEQPmXZjHMxtHcUNVj8HEILsamQqIq+K+pGtim3cZ2IEWnqxTaLw4+jYjwJ+WbsN79+3ey7lWARwxSsU/k07SFtj1wN/9MsYH2YTL8tl0O0II1Featncqn1UyhwXKc3ll6iWVFgRc7TMp/pywa8jQAuLwf2jyU38FQ==
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23) by MN0PR19MB5996.namprd19.prod.outlook.com
 (2603:10b6:208:383::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 13:50:21 +0000
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17]) by CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17%6]) with mapi id 15.21.0709.014; Wed, 23 Dec 2026
 13:50:21 +0000
From: Liu Changjie <liucj1228@outlook.com>
To: Andrew Gaul <gaul@gaul.org>
Cc: linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Yixun Lan <dlan@kernel.org>, 
 kevin zhang <zhangmeng.kevin@linux.spacemit.com>
Subject: Re: SpacemiT K1 (X60): two harts both succeed in one lr.d/sc.d
 compare-and-swap
Date: Wed, 23 Dec 2026 21:49:58 +0800
Message-ID:
 <CH5PR19MB997156757A9EE4F8E1A3A43020AC27A@CH5PR19MB997156.namprd19.prod.outlook.com>
In-Reply-To: <CAHLJwRn-i7-ekcgephTZWszzeKB-WQr7TSnbmvEzNGUFMCF21g@mail.gmail.com>
References: <CAHLJwRn-i7-ekcgephTZWszzeKB-WQr7TSnbmvEzNGUFMCF21g@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033798; l=3312;
 i=liucj1228@outlook.com; s=20261130; h=from:subject:message-id;
 bh=UEM1uWJHxrgeOcOjLOtWgbYLctkbZGegG8eqjwqDic8=;
 b=0b6EmRTFmv4E5hoYmcqpoxR69rthK2YsNxSdYzDRk9UYLrm5rliBneHAA2qjGAgJWprVOTrrH
 xd5Ld2+DG4CAGdom2AGFdXwLc6tnSTjWDIcDtUsysfFp8/7nVmaX48e
X-Developer-Key: i=liucj1228@outlook.com; a=ed25519;
 pk=i6BFrdiJNG0UOwuAiyXtF9ecxYEuqwWBjlQd1+CLrx4=
X-ClientProxiedBy: SE2P216CA0076.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c6::10) To CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23)
X-Microsoft-Original-Message-ID:
 <179803379861.127398.12078051774662095194@outlook.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH5PR19MB997156:EE_|MN0PR19MB5996:EE_
X-MS-Office365-Filtering-Correlation-Id: de77ddca-a989-44b4-c527-08df60fbafe9
X-MS-Exchange-SLBlob-MailProps:
	laRBL560oLSPhlJ95/U7v6W/AahuugGaiXYpyWvVNublXs1/vzi0vVi1Xdw/dN2PX21pCW3pQk8IgRBK0K7WQnaex5aseyPxiNN4KM37TRKRUNfVrQB7Kwesyd9AC9NB5l7MHU8TTSNDK+2cWtE73iETrYc4GrjwT8+moVI6d/ediOihNzE48qUenlfO29i0nSs/cJbi+8MMFqAqe5jVJQChpvcI/VYEJce2xyqUuEPL4703XyfuSEmD6z9IH4yeUR4wSBxTrOmxP3axNu2dUYYxK6TQK8uDRtPocpXmXxOf7kWYtQvq5IhT4mE1ghCxt1LMQwrQ7ugcuY/doOCu0WLrfHoshRk5X+JhP8pR5C2TJUVKnRdxZd8u8ICFXDPO3b6S/u6A3TxQDzogh5dFEMvSmQZVz4GU5my6OnQ6nYFFRxbnh4BRyqVeeIuvIczhUxOU2wQGk/2s/81vI2q16Z4yMI7B+oUR5fJeSC2Bo/1q3Q/vh2o1zMNTbMMri98QhhHripCrEs4BauzSjkGgeTvFAAT6f0sVHpNDlfnbW1ZqpBzcaVM8zpUhnm1x0WHO401qFEo1dGG7j/aVy0tuN+3fs8CNG5DPh7oCFHnw0kyv/y0lDmvQsUi5vyTwog2ZjT28jdIr5ipxw9fXgqxkt50Y6T3hn/4FiaN2Wm/51bHAYG9BgQyVg9X0EY8beS/+ahezRmZFBUN07O0J1Ww7EKGvyXe87+FrJ7N2mzAUbYcK2JI/GYb8c3D5qWJ+3u6DjPvpziO9qiZ2mT9Lvjx5Uel1dDionuMr
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|260925184616899003|6090799003|15080799012|5072599009|37011999003|23021999003|24021099003|4140399003|8060799015|19110799012|13031999006|3412199025|26104999009|440099028|52005399003|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Tk9COEppZEl3ZDdpQllEQ01vb1hNY093MXF0SW5oQXlCQVowbVRsWmVvVC9a?=
 =?utf-8?B?bUhSQUZBbVF4c0k2Wmw4UjlQUWwvbks5SVNSQnQ1SGpLdHNDSFA3RURwblE4?=
 =?utf-8?B?K3Ftbm8wYUYzMEp1ZWxvRVAwZmhnUGI0UzdBQVVBV0dMd1Q2UFRFUE45YlZN?=
 =?utf-8?B?eHhleDlqcG5zWms4TDN5aUxjbDRwNklpUmU4RDRiVG9QZnVVU3Fjb3lIMDVu?=
 =?utf-8?B?UHZNdmJkbWQwR3BwM1lINzZmTnN4eVVMclNXN3pNNHdvSjJ6SEFoTXJGMlZT?=
 =?utf-8?B?OXNkYjhWaDdkTU9LOXVUekk5THRnZkdhTEFjdjV3L3NLekJzaWNrYnBlOXcv?=
 =?utf-8?B?SDVPeENGdlgvcDZ3RGNzNERZVnNQNUhxQlR6RFYzU1UvRlJvaHc3bi80TnVL?=
 =?utf-8?B?OG5IQitpaE9xSk84UFhOMHozUTNMNHVMajhtRzNGZFNWWkNwd2lTa3JhcTdl?=
 =?utf-8?B?c0RsdXovTW45ZFNKN1RZWEhpbk9KUVB2bmFpdWxNeU1vZWhyMFU4bUdoRS8x?=
 =?utf-8?B?bmVnL202V2Q5N3p1aHhZYjAzb1NxeThxZ1J3V0JWOXJCbTBxWjVpWTIwdkph?=
 =?utf-8?B?alBieTlWY3J1MlZiWDBLTFNLeWo3bXVDZGNXV2RDcExERlhZKzRPSUN3bDhB?=
 =?utf-8?B?YThhYWNYTnNLZnJYS1NrWVJXeXV0Rmx5ZUxKRE9OdGRQL2ZYdStvNTJWVkJ3?=
 =?utf-8?B?RVB1T2l4anpYa2ZqWEdGL0M1Y2t5YzRsb2cybnFxN05wSDJFU054Y1plNkZE?=
 =?utf-8?B?SzhVR1g2c21wSlFJQ2Myb0JlV0toYjlMYU9sZC9yMmpBeVJ6NkRqeUs5NUli?=
 =?utf-8?B?eFV1UUZ3NUdIa1FucWhhYzNVSVpLODhUaWd5dElJN0VqU1RCVG0zc3o0alBZ?=
 =?utf-8?B?WXRFUmFCR0xkOFNLRGxqMDA3RGZZZHBUYzZ3UW9kTVM0S2F5dHNOQlpwczVL?=
 =?utf-8?B?czc1aTIyU2pDaXlBQ1N2blA2OGthTDdEOWFyNUl5NUFQSkZxdldmRTA0ajhj?=
 =?utf-8?B?Tlk3OVJ0SVVrQlNlQUZDYkdxWXRVWG43anozVDR6RDJ3YVV2OEIvTncwQVB4?=
 =?utf-8?B?eVJOMmxCQVkzckJtbGRJK1dLa2YrRndIRzN5Yk5mWExwcXVoUHM4aHJyUm8w?=
 =?utf-8?B?MG14ZXdXRXk0MGlvODRwbWNlazYzMkJWVm0yUFVvRGNPWjV3QUpkSis0b0Jn?=
 =?utf-8?B?SXY0K0pvWFpPanQ1cTc3N1RVUTlCekpYSXBtZHhWUWhBRTBLYTd6WjZSRVRX?=
 =?utf-8?B?blBEUXZ5THdzVEMyQlBKc3ZQa3JhVXNzcnZNaWVITTJMd1BqT3d4djFzbWNL?=
 =?utf-8?B?blRSUVdHN3NBenhLZjdNODVSM2NydCtJMllseU1JTVZPd0ZRcVNvb0daNGZJ?=
 =?utf-8?B?Q3BXRmkxMUk3K0E9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YnBoQlJuNjFIcVVFNFduZEFzbGM2dzdEWlRtd010a2FzcWRuUXJYZ3podUhB?=
 =?utf-8?B?dlRrdWZST2o3ZXpQRi9EUm5DWk41b3ZnUGdpUE42Q2hUWHoxU003VUtKV1N3?=
 =?utf-8?B?eTZtNVBIWW9QdzZRRG9Gc1RQNzh2LzhHZXFWbHZPYnVVcnVtMjlKMGJ1YTJN?=
 =?utf-8?B?bWVadktvenFJeTlhamlrWXNDNWt1eDA0ZDdQMVIzRVkzdGNmNDlpOVBCUjZT?=
 =?utf-8?B?aDhlRk92bVJNWlNwMVdDM1dmeWVWRnpVaEFRSlN6c3VaaSs4SzU1UXV0Yyto?=
 =?utf-8?B?czFqczRkUTI5WXpBT2I4eSt6TElXdG5PVFh4T2plN3JwOUtMTTBMcWY4dzVW?=
 =?utf-8?B?eVVYTWIwVjZGc3FkaEltbE9nMUhLR0d6c2pXK1hCWmJ3VSt1bVpFUnFlb29i?=
 =?utf-8?B?UWNvaFI0aHNqdGxsTCs0MVhnT1pveTk5L2g0WmZkMFF3Nmd5dUtiSGx6M2s3?=
 =?utf-8?B?RHZTY2ZTV2s0WnhpUWdPSWF6MzhSWkRnSzNNQ1ZRcmRobDVuYzB6TDltbnMy?=
 =?utf-8?B?azRCMXdPMFBOZnh4S3MwYVFWRnRMeEN0bWlPRUFOT3UrSnYvZFY0ZjJxbUt1?=
 =?utf-8?B?amxSYnpiRFU5UDdIS2VRWkdXTXZPOENUOVN6Qm9QeVowRUlTNngvMTNaR2Yr?=
 =?utf-8?B?Z3lDZUUxR1F3Q3lNSUFxT1QzUGlPcjdQV1Uyd0dyUzlRMUUwMUFRVnlnaFo2?=
 =?utf-8?B?R2pUVDRycGtZWGNDMFVjOU9DRElua2pvZXI3dDBvUW1rRllwNEN5dXBkcm5s?=
 =?utf-8?B?OHRBbjFkSFh5UEdiYTlRaUhJUGR3QmYyL0t6L0ZVTmxUc3VMOEtMcVBycVNH?=
 =?utf-8?B?R01yR053ekJTS2RwVHFKdlg4bGFJMzZWZUVOM2g4cG9rVG5wQStXanNjdVdn?=
 =?utf-8?B?VzJ3bll1M3IvMWI2YlpnWmo4N2YxWHp3b3pwd3Rrc081MXNBSGxwaUFwblhU?=
 =?utf-8?B?TUlrclNvd0xoV1VtSU1Rc2o2YWMzbWtZSW9Nd0F1Zm03SllnVE5ZTGJ2TGp1?=
 =?utf-8?B?azlIdGZsWHVSNXlPVm02ei96a0JjNU8wd29VSm94WTFxVTd6aXNpbUtHRGor?=
 =?utf-8?B?eHA5ZEJXcnptd0JhSVAxTmp6ZndwZmprRk9UVVVyUVE1akV5czloWnA5UFNs?=
 =?utf-8?B?RmlmU0ZsQWVEOTNjdWZCNldOVEdwWFd6SktYU0IrME56TmlXd0xHdTY0Y3By?=
 =?utf-8?B?U2tsLzZZM04waExtbmdKL0Q5K0xiQVJwT2dmYVZac0xZdjJhbkhCc3V3cTMz?=
 =?utf-8?B?ZGVKSTkxYWYvRzVyem5SNVNQQ0xkT1A2cWRVaEx6NGk2b0Y1a0VnUXlXN2Ny?=
 =?utf-8?B?akZrNlQzMEVkbkxFZ0VmckRveVBlTHdUSDVEZjUxQWF5U3NabWFxaVNZM29Q?=
 =?utf-8?B?UlFIblJxRDlIbTI0NVl3aWR0aHU0MUlHTmJlcGFRTjdEMS9FZm9mZ1JxUkJF?=
 =?utf-8?B?bXBQTkcwdG04RDFScjBrT2ZHRDVpYkJaZjFIcnZGQWFRZ2wvU0svaVlmTCtW?=
 =?utf-8?B?V2QrMjNLNVBKMUJnTDRTcUU1Q1J0cDVybFFKL2FrcXNoaElPcG1IcVdvQVdM?=
 =?utf-8?B?azhDYi9ITzk2OFdqOG10eGZwMndzK2lNVmZRbWg4cjdCbEVhd1JCK1FPYkJ2?=
 =?utf-8?B?RktSL1RQQ3I2YXlOQTU0VFdpUzhUdmZNb09GN0hJTDZRNmI2LzFqR3Fnejdl?=
 =?utf-8?B?MFhsZmRKa3ZkeTE1eHA5bnhiSUtscFVUTDM2dXAzeUlmVWVvSktoeC9WWnNr?=
 =?utf-8?B?VUlYZWNJazEyV2tMYTNnU0VUUlFMNHBBVHRycU5YT3hmQXpta2VMeDVMYThx?=
 =?utf-8?B?Ly9TWElWV1BiNWhneXVNSlFId1hybmUzNmtUWE9VYXZBb0VDZGJybDltelov?=
 =?utf-8?B?VXkybEhmeFljRTNSeEJVNWFTdytNR2JTNXdUdTdmN1gyTlE9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de77ddca-a989-44b4-c527-08df60fbafe9
X-MS-Exchange-CrossTenant-AuthSource: CH5PR19MB997156.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 13:50:21.6994
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR19MB5996

Hi Andrew,

> - Can anyone reproduce this on another K1 board, in particular with a
>   mainline kernel?

Yes. On an Orange Pi RV2 (SpacemiT K1, 8 x X60), I saw double wins in
all five default runs on both kernels:

  Mainline: 4dce97c6c265 (unpatched tree, built with
            LOCALVERSION=-rv2 as 7.4.0-rc4-rv2+)
  Vendor:   Orange Pi SDK 6.6.63-ky (ae9e974d3e19, with x1-can0.dtbo)
  Firmware: OpenSBI 1.3 (SBI v1.0, impl ID=0x1, Version=0x10003)
            from u-boot-orangepi 89bff4a7e4ca, shared by both boots

Because both kernels ran on the same OpenSBI/U-Boot firmware, this
rules out a kernel-only issue but does not separate CPU hardware from
firmware.

The CPU IDs (mvendorid, marchid, mimpid) match your BPI-F3. All eight
cores ran at 1.6 GHz with the performance governor on both boots.
I built your attached scav15.c with GCC 13.3.0 (-O2 -pthread); the
resulting binaries were byte-for-byte identical across the two boots.

Each number is the "double wins" count for one run of 100,000 cells
over 50 rounds (5,000,000 cells total); the trailing "1" enables
prefault=1.

                             Mainline         Vendor
  ./scav15                   15 22 28 18 25   14 12 13 13 10
  ./scav15 100000 50 1        7  7  4  8  5    6  5  5  5  1
  taskset -c 0 ./scav15       0  0  0  0  0    0  0  0  0  0
  rebuilt with -DNARROW=sd    0  0  0  0  0    0  0  0  0  0

> - Whether it depends on which cores the two threads run on.

On both kernels, sysfs reports that CPUs 0-3 share one L2 and CPUs 4-7
share another. I modified scav15.c to pin each worker thread to a
separate CPU with pthread_setaffinity_np() and added a ready barrier
before the start flag, then ran the default, prefault=1, and
-DNARROW=sd cases on two same-cluster pairs and two cross-cluster
pairs. Disassembly confirmed that worker() had the exact same machine
code as in the original binary, and -DNARROW=sd changed only
sh t6,0(a4) to sd t6,0(a4).

                             Mainline         Vendor
  CPUs 0,1 (same L2)         35 14 23 28 30   30 16 24 30 25
  CPUs 0,1 prefault=1         4  8  7  9  5    7  5  7  4  6
  CPUs 0,1 -DNARROW=sd        1  0  0  1  0    0  0  0  0  0
  CPUs 4,5 (same L2)         30 24 24 22 30   25 23 19 25 30
  CPUs 4,5 prefault=1         7  6  4  7  8    5  9  4  7  3
  CPUs 4,5 -DNARROW=sd        0  0  1  0  0    0  0  0  0  0
  CPUs 0,4 (two L2s)          1  4  1  3  1    2  3  0  2  1
  CPUs 0,4 prefault=1         2  0  1  2  1    2  2  1  3  2
  CPUs 0,4 -DNARROW=sd        0  0  0  0  0    0  0  0  0  0
  CPUs 1,5 (two L2s)          3  0  2  2  2    5  2  1  3  0
  CPUs 1,5 prefault=1         1  3  1  1  0    1  1  1  3  1
  CPUs 1,5 -DNARROW=sd        0  0  0  0  0    0  0  0  0  0

Two points stand out:

- Double wins still reproduced on cross-cluster pairs (0,4 and 1,5) at
  a lower rate on both kernels, including with prefault=1.
- With same-cluster pinning on mainline, -DNARROW=sd was not
  completely clean: CPUs 0,1 saw double wins=1 in two of five runs and
  CPUs 4,5 saw double wins=1 in one of five runs (wins=5000001,
  exit=1). Including the five unpinned runs above, all 25 vendor
  -DNARROW=sd runs and the other 22 mainline -DNARROW=sd runs were
  zero.

Thanks,
Liu Changjie
