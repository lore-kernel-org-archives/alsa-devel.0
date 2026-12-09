Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAE5606A31D
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=to2CX2Mk;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=KJoFkQLF
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 00D4E6026D;
	Wed,  9 Dec 2026 17:59:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 00D4E6026D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796835564;
	bh=EcOcIM6tk9K4ythah/+CdxpFj0LjaJVsgtgRqHVZbKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=to2CX2Mk3zZRQTxJUvh8a7T3vwLi58rodKEhh0R4Cb3gUbt3H1VRGhb1ePigG9WbE
	 WZt4/b5n+HtMAW3nWM30ULBLodIbrMPfLX5rkw2VQi+43pw7xNJytCYSeUAHOKTRCA
	 RuDR+DKmO4R+OKvTzPPyLzrO3Bj2OhikuGhzLW5E=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 36338F80841; Wed,  9 Dec 2026 17:56:37 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2A6C9F80854;
	Wed,  9 Dec 2026 17:56:37 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5BAC6F80518; Wed,  9 Dec 2026 16:05:42 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.23
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796828736;
	b=GiqAZtUwsrD7eMohSowgNFbAZ1pHmKIyBTcEcAdHAVy3ZTiT8B4i7ZWoOq4T5OugSU12
	 GZhcc+d95plW8VWOmyjcnl2pqle6iRh4Q4NFHSeS9pMk3NoICGlsNdO24uml5r/wNmBne
	 DWybKGS0eBDVomxFN1ZDRABAwC6LIL2fZ+pvwYBz9ODFi5cB3cHW6oh4w+bCJa72WMcsQ
	 6Iv8LRH/ylBPcCEWs/kUS3p/HlIvum3BY82safBXihkDTSc3KdU/Y09lZX5f9Hc/hUeft
	 rDR7Tti2WSj/ZQt44YMSCLWwwN9nD2s08HINEJC9YscMfBNbJMHalw/IvTnrqR4/LeA==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796828736;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=EcOcIM6tk9K4ythah/+CdxpFj0LjaJVsgtgRqHVZbKY=;
	b=hEXGqpP8Rx3FY11V5tdwJFUNqE7a6m0eYZr5bRd9/ZALJIsbmQskdg0vO+2zmmiyChn6
	 PvR8oHVLNbKeXXaXiN/ywcmnN/47GkVzfy54RuShlcSNn3Ng0VyByOVUmp3tl/p9g+olp
	 63MIjJb8DtBv6xaurEBtpnQprWcIAhCvoGCKwr/N1CIyqUyhyjsZxuklipkLE9rJPdSDw
	 flCEb85noZhPnFqr52HZk/Ap6/BA1IYcP4TL/7FU8xJvbCJh38+TZmAdKX4eynR/k43FJ
	 NMqv9ytOf9Yj5UbtKudBfSkJ5Tq5ttIaInQcoVWiqx3uociYF2fbl+0vN9hGqhT1m1w==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256
 header.s=selector1 header.b=KJoFkQLF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.23
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazolkn19010023.outbound.protection.outlook.com [52.103.2.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 12D95F80088
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 16:05:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 12D95F80088
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256
 header.s=selector1 header.b=KJoFkQLF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XDXVBmaMb3tvHflUfyFKG4x9vXWGa6ppChIf52bhwsAPT6//1NQtxGjndjjTxmT+gVadNAuv+7cDPOB/3xB06yDgq2SojyPLcscNgudC9ILcEmagy5BvZ3FMw7ZzZDwm30enmQdTG8rO5Ot7JLeq8NTu2tDlEd6+WclbN2MtCnKVJFT0UwSqyCtJJZshzwitYi7WnEMXkSaacxko35r8nINFlxFRDCxGhAzsmdLHR2zH2Q0xuXIkDkcjEJW9dT7Y44GL3bhVFoZ18ItgzSirotHEzJvdvlnF/qpMXDyIVUZhwTOAwanEDK6j1Xf9bsGkxkG1qH9Ui0KdabfZn9YJog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HMdj2IZXkG9cTlUMy2av9t43s8Jj29lt3O8X8WI2AY4=;
 b=t4eUbgBVSwMbcKkVHjBeOXgj3vVHdaAILIuoe8NKPUDwIyNhwv1FAmB9vxVXCJF5GmuZgE9UjYO9gWJUgtRKF/80eJ3S+jxp/MYnWLZXQi5gJO7Ls3zkTzcreXoNSjcGNCRwRTqBugXy53RsZ85iyQSa4PR3Y0C0TPZ8k9rC5f4NxAgft+MJnsPXLdVaupPrNs8WNG9Hz+Cj0SZvzszEXqwWDPEKQeTAk0GGanuFxbHmw4Z7wTyRVh5gBIqEb7OqQ6VLJC6PvFxWOGTHfN9KmIpUS+wrUX3x9ozft0owqtCfPN+qr2Y5GaOAkMxB9FbK3Wi09mhl9y/3sM5Rn9Me8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HMdj2IZXkG9cTlUMy2av9t43s8Jj29lt3O8X8WI2AY4=;
 b=KJoFkQLF+G4IsSmBhXdjpzOxLyj/XyZ1OCRNqU9dMIV4JkpnxBrRzfgUXy+1fzB4azu4iffLNZqJdjByZQfDNSINwP2IADyvyaw/MFetaRX2evxQr5qx9RSiKN0RxQgvcqI5iMZFiSKH4QTNt0m3fDyp1/eWnPcVzIdV2gnSSLIhvUb7tX+KgwdOOkqWHJodLYWKfi9gNWu4qz4TJGIddmQHOgm6qrjkGTuI9x1d4xVWfd84VL35R/eoktQEPFyUlYdqABLQf2VJ9nJv7yVb87x/b6L5LtRfDVGlOMBMZv0Fc8ADX4RLJWgbr4vdRwfU+Kvewqm8Dql06BHczh7jSw==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by IA0PR19MB8018.namprd19.prod.outlook.com (2603:10b6:208:48f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:05:28 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:05:28 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: xiaqinghuan@mail.ustc.edu.cn
Cc: alsa-devel@alsa-project.org,
	broonie@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	robh@kernel.org,
	tiwai@suse.com,
	wangweidong.a@awinic.com,
	marco_giunta@outlook.it
Subject: Re: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic AW88461
 speaker amplifier driver
Date: Wed,  9 Dec 2026 16:05:18 +0100
Message-ID: 
 <SN6PR19MB23031A4D5E001CD5AA267EF6FC552@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201060310.2982169-3-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201060310.2982169-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZR0P278CA0122.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:20::19) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID: 
 <20261209150518.32459-1-marco_giunta@outlook.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|IA0PR19MB8018:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b0cb8ba-6b56-41c3-f87d-08df5605dc75
X-Microsoft-Antispam: 
	BCL:0;ARA:14566002|23021999003|55001999006|12121999013|15080799012|24021099003|19110799012|8060799015|25010399006|260925184616899003|5072599009|41001999006|51005399006|40105399003|12091999003|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info: 
	=?us-ascii?Q?sGBLDYaKggse3PQVtAqIBmoytscNIjCc5n/VgyxIOGaL1ME7wLRQpJ8Gsy0I?=
 =?us-ascii?Q?/VAo2CZli4giefueIyUrYGCIF9b+SsH7qTshpSX7K3hosnLwcXqEIzeRnl/y?=
 =?us-ascii?Q?IbqH5xNz/epW6GMeYArupj4tH1bIdwwl4I9lfLAUtD01QPmcNPeuN6yjJxuC?=
 =?us-ascii?Q?kOTimRkCfsWZ5sxq9FiHVbVXOuv+u1ueKU+KrlPujOFJyXhlaGEgcEHLc8c0?=
 =?us-ascii?Q?9TLlyPPATcPfp3XP/hcHuTq1/165u67HPL0jTbv9OH7EvANpOEcUTHkEN/Sv?=
 =?us-ascii?Q?S5GfWlQzJ0BHDDx35IKphs8J8T6ySLCQkeP08rZ9C6P02fSbtajz8zo3hxYX?=
 =?us-ascii?Q?A3InDU/V79ZAgWbHnAfePDxw8sN5kn5MsN3od+594sIz7pmjHX8Ko+1um0Y2?=
 =?us-ascii?Q?Xkp2YORGOM+URQ/3ZcHFaPV38FY8YvQdnuVybahDNF5hoCnvlfTCdSNd1hcO?=
 =?us-ascii?Q?P4NHTXcPR6J9Zij3hpCpLPJU2cgeWbjXLafR/2VT27gzbiMuSs3MnX48R6yI?=
 =?us-ascii?Q?zxTuclZPf0VFrKlATuFYwYa+/4zn2HZc/1s3Je/dRHkjft3UIU2hmlUhb+Ha?=
 =?us-ascii?Q?HoNNP3uKHrSt8eI3uGVQBRKTVBHyeC+5+BvdhK68QtUm/Ucm4YIf0l4pIOQ0?=
 =?us-ascii?Q?idih0/0zkqLXI7/MNHrYzQaDZWl7JNFqzcGtCN9WW6qdoAGlmCUxcMeUO0qK?=
 =?us-ascii?Q?YZ/vZW7B0Ek1JF5Q0In7KhYh5srrQQMnEjW/PZaFMOyotUmQC14pHTpUREjS?=
 =?us-ascii?Q?zAv1CqSf0PAmXgNEplrtFuCeG5Sq6g+nYEnV4LQw//XsTvSgF3zj3gualtba?=
 =?us-ascii?Q?UOddngrOcAojgACwslg4fjXNbIxGzlkg3kMn3+7y9PwjwASjIcB8XGo7Bs/1?=
 =?us-ascii?Q?kkg5n7TlVwWG3yGxW+fI0JlWFyAUTg5i5Pgkuguz8a9jELy17jPkLYLCn73G?=
 =?us-ascii?Q?s0p3d2jgGMHb6oZG6r3eoCKXFAY8npI58Qtv3jhh6DYSFsSKaFMFE8/pDNkg?=
 =?us-ascii?Q?vykd0X9umh+Y/L0NWRw58d5Bm22CnOyYHOHifUzYsnhFtTCO6MeqMA3uPdXw?=
 =?us-ascii?Q?sr79y91F9mpI1ZaXh91hNxzSqoSibQ=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	=?us-ascii?Q?pZi2QIbrg5hvF5xtee7jqbk8nyWkjjMn+rOMENBGijgkDSaRB+4auqSBjG6h?=
 =?us-ascii?Q?pgDgJ9fgDI/SMqYctnZ0xjy/gh1BlR+20gxvuUPkK3we+hntCFlARWFcIKPe?=
 =?us-ascii?Q?GolulJZKX9QIzzIML/d0vC7jBs+x1DcbxnpqsLWjl9pdyUYlY3ms0j5l+gwp?=
 =?us-ascii?Q?BMsChX1USQOotwvZlGJYWyNuqKp3nXLLVBeh8vlT8aO+zi2tyWBHoqnJhN06?=
 =?us-ascii?Q?WrPWEa6y23eGNa/APzX7WrFqHylvPhWg0eOoypIKkpL0aWcU6LG/pJygIA36?=
 =?us-ascii?Q?9D3ZQG3LlKCFo4WJnIR19v0l5maY7jyuc3q3B/BqoFcXcfJdIxJ9TassAMBJ?=
 =?us-ascii?Q?70V5hkB5jaRB6WIvMFppJTymzICG0GfjcGxN1Db9C5lVuW85H1VUqpnZxS2o?=
 =?us-ascii?Q?//U/1R41Z4jCfW8zBLHPMRc0W2StAwrly3HoyXyha96/JzEa7wD0m7zUDpkK?=
 =?us-ascii?Q?buISD+OM66bljG6zYv0O3VM+idZdwLZH5wQDmb9BGAzY9K5TRtLEm3AwyVzf?=
 =?us-ascii?Q?zmrmeatTvb7vUWZi+7Ka9PmxsL7d5nnQjF7rg4QTxxflx4bKn/vjVW7Rq/Db?=
 =?us-ascii?Q?zDYtSE3Q5wdxzkVWsdhKMAbWNjarpzO8TZHpQDhLLcj7Pwpm1r8S4UnLsnSm?=
 =?us-ascii?Q?lmCkm+akgW9zYbEYW7UjDaC414AtKYLPWkeB4oM2+WFBq8F1Pzw9Jgtl2jZY?=
 =?us-ascii?Q?sxu41+/sSeULs2Cfvja7O9SOOu5fuTY+rHxBy83U1wDxA1I4Djx2G5q3tGXB?=
 =?us-ascii?Q?jWYTjJjn8zbmEjIVW+oPSzHh+vDRi8c2cnK5KRnNsvBlYOCiU0bNlOqfoL7r?=
 =?us-ascii?Q?7U4jHTlVWC7tfb7bA4xhGfcNcG41axiFJzfLY+/K+ZcD6/OG5tJSwqaxROZo?=
 =?us-ascii?Q?LY6G84PT+Oj6NmagWhIVEQ31xAPJrz2pcqMr5xjMOMf4iwX4qZkZHcxYFmQV?=
 =?us-ascii?Q?AreQG3kYUaDGTLOEpyBit0GDs3OJS+Mm/7Z9jS05s49J47YkIYBoWcY9cmaa?=
 =?us-ascii?Q?jb5ft6MKpkrKZBokv+oAo8GyhNmC37/WUQZB+bu2UIS8Mz+rPDe1QGhUEW5Q?=
 =?us-ascii?Q?5JsJkyxKsVAFYRu12xPPkSHcqAKIecka5vR5xfr10I3cQQCR3wNpvdsI0JxM?=
 =?us-ascii?Q?fys9rxE9F2aGsujYKfZvRiJnjTAZASK3tWyL4Jb656dQQ3ASfVd8MrP9SdRV?=
 =?us-ascii?Q?s3P5Xq5Uipr0rXlK5thCvbEfJrUbn4U9YQuQp352ytSJY+JJcvuN+awwqxJM?=
 =?us-ascii?Q?Trfb5dSpYpc6p54MhDchKMt5EhTMWKbg/m/zfro/4YWGJ+o3zgL/mfKxXHAJ?=
 =?us-ascii?Q?u26HtDV7TA0fYe74YqUsUUflMjLl3dXUI2oEJcuT8LXTZ/jvT1mUAcRsfVlM?=
 =?us-ascii?Q?vAEvlMJrHcib16YesQZahec/jOvM?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 5b0cb8ba-6b56-41c3-f87d-08df5605dc75
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:05:28.6924
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR19MB8018
X-MailFrom: marco_giunta@outlook.it
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: MSR7ABNUY25NM7HKNKVUPIWJOQH7VCWA
X-Message-ID-Hash: MSR7ABNUY25NM7HKNKVUPIWJOQH7VCWA
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:55:41 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CT2PMEYLPMAAWYHDY2EHL5EBXEIJULMA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

> The AW88461 is an I2S speaker amplifier of the AW88395 family, used as the
> speaker PA on Lenovo TB322FC tablets.  It reports PID 0x2308 and is tuned
> from an ACF firmware image, so the AW88395 device library is reused for
> parsing and profile selection instead of duplicating it.
> 
> Unlike its siblings the part has no sample-level VCALB backup register,
> and it must be brought up as PWDN -> PLL lock -> AMPPD -> TXEN with a
> volume ramp in both directions.  That sequencing runs from a work item
> because the PCM trigger callback itself runs in atomic context.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates quoted in the cover letter; the design decisions and
> any errors are the author's.
> 
>  sound/soc/codecs/Kconfig   |  14 +
>  sound/soc/codecs/Makefile  |   2 +
>  sound/soc/codecs/aw88461.c | 657 +++++++++++++++++++++++++++++++++++++
>  3 files changed, 673 insertions(+)
>  create mode 100644 sound/soc/codecs/aw88461.c
> 
> diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
> index ba59dabeeccd..6ec05c0cd62f 100644
> --- a/sound/soc/codecs/Kconfig
> +++ b/sound/soc/codecs/Kconfig
> @@ -60,6 +60,7 @@ config SND_SOC_ALL_CODECS
>  	imply SND_SOC_AW88166
>  	imply SND_SOC_AW88261
>  	imply SND_SOC_AW88399
> +	imply SND_SOC_AW88461
>  	imply SND_SOC_BT_SCO
>  	imply SND_SOC_BD28623
>  	imply SND_SOC_CHV3_CODEC
> @@ -667,6 +668,19 @@ config SND_SOC_AW8738
>  	  SND_SOC_SIMPLE_AMPLIFIER, but additionally allows setting the
>  	  operation mode using the Awinic-specific one-wire pulse control.
>  
> +config SND_SOC_AW88461
> +	tristate "Awinic AW88461 I2S amplifier"
> +	depends on I2C
> +	select REGMAP_I2C
> +	select GPIOLIB
> +	select FW_LOADER

I don't think select FW_LOADER is needed. No Awinic codec in the tree
selects it, and request_firmware() has stubs.

> +	select SND_SOC_AW88395_LIB
> +	help
> +	  Enable playback through the Awinic AW88461 amplifier, using the
> +	  speaker tuning image named in devicetree.
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called snd-soc-aw88461.
> +
>  config SND_SOC_AW88395_LIB
>  	select CRC8
>  	tristate
> diff --git a/sound/soc/codecs/Makefile b/sound/soc/codecs/Makefile
> index 3826f9e4fce8..3f08d2053524 100644
> --- a/sound/soc/codecs/Makefile
> +++ b/sound/soc/codecs/Makefile
> @@ -56,6 +56,7 @@ snd-soc-aw88166-y := aw88166.o
>  snd-soc-aw88261-y := aw88261.o
>  snd-soc-aw88399-y := aw88399.o
>  snd-soc-aw88399-lib-y := aw88399-lib.o
> +snd-soc-aw88461-y := aw88461.o
>  snd-soc-bd28623-y := bd28623.o
>  snd-soc-bt-sco-y := bt-sco.o
>  snd-soc-chv3-codec-y := chv3-codec.o
> @@ -504,6 +505,7 @@ obj-$(CONFIG_SND_SOC_AW88166)	+=snd-soc-aw88166.o
>  obj-$(CONFIG_SND_SOC_AW88261)	+=snd-soc-aw88261.o
>  obj-$(CONFIG_SND_SOC_AW88399)	+= snd-soc-aw88399.o
>  obj-$(CONFIG_SND_SOC_AW88399_LIB) += snd-soc-aw88399-lib.o
> +obj-$(CONFIG_SND_SOC_AW88461)	+= snd-soc-aw88461.o
>  obj-$(CONFIG_SND_SOC_BD28623)	+= snd-soc-bd28623.o
>  obj-$(CONFIG_SND_SOC_BT_SCO)	+= snd-soc-bt-sco.o
>  obj-$(CONFIG_SND_SOC_CHV3_CODEC) += snd-soc-chv3-codec.o
> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> new file mode 100644
> index 000000000000..13144a6b2d6f
> --- /dev/null
> +++ b/sound/soc/codecs/aw88461.c
> @@ -0,0 +1,657 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Awinic AW88461 I2S amplifier (PID 0x2308).
> + * Register layout and power sequencing follow the AWINIC PID 2308 driver.
> + */
> +#include <linux/bitfield.h>
> +#include <linux/delay.h>
> +#include <linux/firmware.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/i2c.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>
> +#include <linux/string.h>
> +#include <linux/unaligned.h>
> +#include <linux/workqueue.h>
> +#include <sound/pcm_params.h>
> +#include <sound/soc.h>
> +
> +#include "aw88395/aw88395_device.h"
> +
> +#define AW88461_ID		0x00
> +#define AW88461_SYSST		0x01
> +#define AW88461_SYSINTM		0x03
> +#define AW88461_SYSCTRL		0x04
> +#define AW88461_SYSCTRL2		0x05
> +#define AW88461_I2SCTRL1		0x06
> +#define AW88461_NGCTRL3		0x5e

Not strictly necessary, but consider naming these AW88461_*_REG to make
their purpose clearer and for symmetry with the other awinic codecs.

> +#define AW88461_CHIP_ID		0x2308
> +#define AW88461_SOFT_RESET	0x55aa

Likewise, this would be clearer/more standard as AW88461_SOFT_RESET_VALUE.

> +#define AW88461_PWDN		BIT(0)
> +#define AW88461_AMPPD		BIT(1)
> +#define AW88461_HMUTE		BIT(8)
> +#define AW88461_TXEN		BIT(13)
> +#define AW88461_I2SEN		BIT(3)

AW88461_I2SEN is defined here as BIT(3), but I2SEN is bit 6 of SYSCTRL
according to the datasheet. In I2SCTRL1, BIT(3) is the top bit of I2SSR,
and 0b1000 is the 48 kHz code, so it currently works by coincidence
and breaks as soon as other rates are added. This driver never sets
the real I2SEN bit.

> +#define AW88461_ULS_HMUTE	BIT(15)
> +#define AW88461_VOLUME		GENMASK(9, 0)
> +#define AW88461_NOISE_GATE	BIT(0)
> +#define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
> +#define AW88461_BOOST_READY	BIT(9)
> +#define AW88461_SWITCHING	BIT(8)
> +#define AW88461_FAULTS		(BIT(11) | BIT(3) | BIT(1))

Also, again for readability and consistency, consider renaming all of
these to AW88461_*_MASK, since you use them as bitmasks in
regmap_update_bits() calls. For example, AW88461_VOLUME_MASK is much
clearer imo.

On the other hand, good job on immediately using BIT() and GENMASK()
instead of the manual bitmask arithmetic in the original Awinic driver.
This is one of the few things I don't recommend copying from the other
upstream Awinic drivers.

> +
> +struct aw88461 {
> +	struct aw_device aw_dev;
> +	struct gpio_desc *reset;
> +	/* Serialize DAPM power transitions and mixer/DAI register access. */
> +	struct mutex lock;
> +	struct work_struct start_work;
> +	unsigned int volume;
> +	unsigned int profile_volume;
> +	unsigned int profile_txen;
> +	unsigned int i2sctrl1;
> +	bool enabled;
> +	bool running;
> +	bool powered;
> +	/* Register sequence of the Music profile, replayed after a reset. */
> +	u8 *seq;
> +	size_t seq_len;
> +};

It's not mandatory to have a separate header file to host your macros and
structs, especially when you have a small number of declarations, but please
consider doing it anyway for tidiness and symmetry with the other Awinic
codecs. Also, I think you are missing some defines here (see below), which
makes adding a separate .h file even more sensible IMO.

> +
> +static const struct regmap_config aw88461_regmap_config = {
> +	.reg_bits = 8,
> +	.val_bits = 16,
> +	.val_format_endian = REGMAP_ENDIAN_BIG,
> +	.max_register = 0x7f,
> +};
> +
> +static void aw88461_reset(void *data)
> +{
> +	struct aw88461 *amp = data;
> +
> +	gpiod_set_value_cansleep(amp->reset, 1);
> +}
> +
> +static int aw88461_apply_seq(struct aw88461 *amp)
> +{
> +	struct regmap *map = amp->aw_dev.regmap;
> +	unsigned int i, address, value;
> +	int ret;
> +
> +	ret = regmap_write(map, AW88461_ID, AW88461_SOFT_RESET);
> +	if (ret)
> +		return ret;
> +	usleep_range(1000, 1200);
> +	for (i = 0; i < amp->seq_len; i += 4) {
> +		address = get_unaligned_le16(amp->seq + i);
> +		value = get_unaligned_le16(amp->seq + i + 2);
> +		/* PID 2308 has no software VCALB register; ff is its sentinel. */
> +		if (address == 0xff)
> +			continue;
> +		if (address == AW88461_SYSINTM)
> +			value = 0xffff;
> +		if (address == AW88461_SYSCTRL) {
> +			amp->profile_txen = value & AW88461_TXEN;
> +			value |= AW88461_PWDN | AW88461_AMPPD |
> +				 AW88461_HMUTE | AW88461_ULS_HMUTE;
> +			value &= ~AW88461_TXEN;
> +		}
> +		if (address == AW88461_SYSCTRL2) {
> +			amp->profile_volume = value & AW88461_VOLUME;
> +			value |= AW88461_VOLUME;
> +		}

All of these would read better as a switch on the address instead of
a bunch of ifs.

> +		ret = regmap_write(map, address, value);
> +		if (ret)
> +			return ret;
> +	}
> +	return 0;
> +}
> +
> +/*
> + * Park the chip in a silent, powered-down state.  The driver deliberately does
> + * not latch an error (and does not touch the profile loaded into the chip), so
> + * that the DAPM power-up event of the next playback can retry.
> + *
> + * This is entered from any failed step of the stop/start sequences, so it has
> + * to finish the job aw88461_stop() could not: leaving TXEN asserted would make
> + * the next start() bring the chip out of power-down with the transmitter
> + * already enabled instead of following PWDN -> PLL lock -> AMPPD -> TXEN, and
> + * leaving the attenuated volume behind would make start() jump to full volume
> + * before its fade-in begins.
> + */
> +static int aw88461_down(struct aw88461 *amp, int error)
> +{
> +	struct regmap *map = amp->aw_dev.regmap;
> +
> +	amp->powered = false;
> +	if (regmap_update_bits(map, AW88461_SYSCTRL,
> +			       AW88461_HMUTE | AW88461_ULS_HMUTE,
> +			       AW88461_HMUTE | AW88461_ULS_HMUTE))
> +		dev_err(amp->aw_dev.dev, "failed to mute the amplifier\n");
> +	if (regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0))
> +		dev_err(amp->aw_dev.dev, "failed to disable the transmitter\n");
> +	/* Write the register directly: aw88461_set_volume() is defined below. */
> +	if (regmap_update_bits(map, AW88461_SYSCTRL2, AW88461_VOLUME, 1023))
> +		dev_err(amp->aw_dev.dev, "failed to reset the volume\n");
> +	if (regmap_update_bits(map, AW88461_SYSCTRL,
> +			       AW88461_AMPPD | AW88461_PWDN,
> +			       AW88461_AMPPD | AW88461_PWDN))
> +		dev_err(amp->aw_dev.dev, "failed to power down the amplifier\n");
> +	return error;
> +}
> +
> +/*
> + * The fault bits of SYSST are sticky in the chip, so a hardware fault needs a
> + * reset; the ACF register sequence and the I2S format computed in hw_params()
> + * are replayed afterwards because the reset also drops them.
> + */
> +static int aw88461_recover(struct aw88461 *amp, unsigned int status)
> +{
> +	dev_err(amp->aw_dev.dev, "amplifier fault, status %#x\n", status);
> +	aw88461_reset(amp);
> +	usleep_range(1000, 1200);
> +	gpiod_set_value_cansleep(amp->reset, 0);
> +	usleep_range(2000, 2500);
> +	amp->powered = false;
> +	if (aw88461_apply_seq(amp))
> +		return -EIO;
> +	if (amp->i2sctrl1)
> +		regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
> +				   GENMASK(9, 0), amp->i2sctrl1);

Here you are updating using GENMASK(9, 0) of I2SCTRL1, which also clears
I2SMD and overwrites I2SSR. Please fix this. Also, please don't use magic
masks, define more macros instead.

> +	return aw88461_down(amp, -EIO);
> +}
> +
> +static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
> +{
> +	return regmap_update_bits(amp->aw_dev.regmap, AW88461_SYSCTRL2,
> +				  AW88461_VOLUME, min(attenuation, 1023U));
> +}
> +
> +static int aw88461_fade(struct aw88461 *amp, int from, int to,
> +			unsigned int delay_us)

I'm not a fan of using "from", "to" and "step" as variable names.
Can you find something more specific/clearer? However, this is just my
personal preference, so don't stress too much changing these.

> +{
> +	int step = from < to ? 64 : -64;

Same as above for 1023 (mute volume) and 64 (fade step), which appear in
several places: no magic numbers, and stay in line with the Awinic codebase.

> +	int ret;
> +
> +	while (from != to) {
> +		ret = aw88461_set_volume(amp, from);
> +		if (ret)
> +			return ret;
> +		usleep_range(delay_us, delay_us + 10);
> +		from = step > 0 ? min(from + step, to) : max(from + step, to);
> +	}
> +	return aw88461_set_volume(amp, to);
> +}
> +
> +static int aw88461_stop(struct aw88461 *amp)
> +{
> +	struct regmap *map = amp->aw_dev.regmap;
> +	int ret;
> +
> +	if (!amp->powered)
> +		return 0;
> +	amp->powered = false;
> +	ret = regmap_update_bits(map, AW88461_SYSCTRL,
> +				 AW88461_ULS_HMUTE, AW88461_ULS_HMUTE);
> +	if (ret)
> +		return aw88461_down(amp, ret);
> +	ret = aw88461_fade(amp, min(amp->profile_volume + 1023 - amp->volume, 1023U),
> +			   1023, 500);
> +	if (ret)
> +		return aw88461_down(amp, ret);
> +	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_HMUTE, AW88461_HMUTE);
> +	if (ret)
> +		return aw88461_down(amp, ret);
> +	usleep_range(10000, 10500);
> +	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
> +	if (ret)
> +		return aw88461_down(amp, ret);

All these identical return aw88461_down(amp, ret) calls could be turned
into a goto for clarity.

> +	usleep_range(1000, 1200);
> +	ret = regmap_update_bits(map, AW88461_SYSCTRL,
> +				 AW88461_AMPPD | AW88461_PWDN,
> +				 AW88461_AMPPD | AW88461_PWDN);
> +	return ret ? aw88461_down(amp, ret) : 0;

IMO one shouldn't abuse ternary operators just to save two lines.
I think it's more readable if you do something like

if (ret)
    return aw88461_down(amp, ret);
return 0;

Then if you add a goto as I suggested above you can even "recycle" the
same returns as in the rest of the code:

if (ret)
    goto down;

return 0;

down:
return aw88461_down(amp, ret);

Or something along these lines.

> +}
> +
> +static bool aw88461_active(struct aw88461 *amp)
> +{
> +	return READ_ONCE(amp->enabled) && READ_ONCE(amp->running);
> +}
> +
> +static int aw88461_start(struct aw88461 *amp)
> +{
> +	struct regmap *map = amp->aw_dev.regmap;
> +	unsigned int status = 0, noise_gate, ready;
> +	int ret;
> +
> +	if (amp->powered || !aw88461_active(amp))
> +		return 0;
> +	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_PWDN, 0);
> +	if (ret)
> +		goto down;
> +	amp->powered = true;
> +	usleep_range(2000, 2200);
> +	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
> +				       (status & AW88461_PLL_LOCK) == AW88461_PLL_LOCK ||
> +				       (status & AW88461_FAULTS) ||
> +				       !aw88461_active(amp),
> +				       2000, 100000);

Please turn the delays and poll timeouts in start/stop into named macros
instead of magic numbers, and keep them in line with the vendor driver:
aw882xx polls PLL and SYSST 10 times every 2 ms (similarly to the other
Awinic drivers), while here the PLL poll is 100 ms; also, it waits 5 ms
after mute on stop, here it's 10 ms. If the difference is intentional,
a comment here (or possibly in the commit message) should say why.

> +	if (ret) {
> +		dev_err(amp->aw_dev.dev, "PLL lock failed: %d, status %#x\n", ret, status);
> +		goto down;
> +	}
> +	/*
> +	 * aw88461_active() may have changed while the poll was running, so check
> +	 * the expected status bits instead of trusting the escape condition.
> +	 */
> +	if (!aw88461_active(amp))
> +		return aw88461_stop(amp);
> +	if (status & AW88461_FAULTS)
> +		return aw88461_recover(amp, status);
> +	if ((status & AW88461_PLL_LOCK) != AW88461_PLL_LOCK)
> +		return aw88461_stop(amp);
> +	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_AMPPD, 0);
> +	if (ret)
> +		goto down;
> +	usleep_range(1000, 1200);
> +	ret = regmap_read(map, AW88461_NGCTRL3, &noise_gate);
> +	if (ret)
> +		goto down;
> +	ready = AW88461_PLL_LOCK | AW88461_BOOST_READY;
> +	if (!(noise_gate & AW88461_NOISE_GATE))
> +		ready |= AW88461_SWITCHING;
> +	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
> +				       (status & ready) == ready ||
> +				       (status & AW88461_FAULTS) ||
> +				       !aw88461_active(amp),
> +				       2000, 20000);
> +	if (ret) {
> +		dev_err(amp->aw_dev.dev, "amplifier ready failed: %d, status %#x\n", ret, status);
> +		goto down;
> +	}
> +	if (!aw88461_active(amp))
> +		return aw88461_stop(amp);
> +	if (status & AW88461_FAULTS)
> +		return aw88461_recover(amp, status);
> +	if ((status & ready) != ready)
> +		return aw88461_stop(amp);
> +	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN,
> +				 amp->profile_txen);
> +	if (ret)
> +		goto down;
> +	ret = regmap_update_bits(map, AW88461_SYSCTRL,
> +				 AW88461_HMUTE | AW88461_ULS_HMUTE, 0);
> +	if (ret)
> +		goto down;
> +	ret = aw88461_fade(amp, 1023,
> +			   min(amp->profile_volume + 1023 - amp->volume, 1023U), 100);
> +	if (ret)
> +		goto down;
> +	return 0;
> +down:
> +	return aw88461_down(amp, ret);

In this function you mix gotos and direct returns. Please make error
handling more consistent and easier to read (i.e. maybe pick a single
style).

> +}
> +
> +/*
> + * Pick the Music profile.  V1 ACF images are renumbered sequentially by
> + * aw_dev_create_prof_name_list_v1(), so the id is useless there and the name
> + * the library built for each entry has to be used instead.
> + */

Only the "Music" profile is ever used, and there's no way to select
another one. Why? Please expose profiles like the other Awinic drivers do
(profile info/get/set using the names from the ACF) instead of hard-coding
one.

> +static int aw88461_music_profile(struct aw_device *aw_dev, u32 hdr_version)
> +{
> +	struct aw_prof_info *info = &aw_dev->prof_info;
> +	unsigned int i;
> +
> +	if (hdr_version == AW88395_CFG_HDR_VER_V1) {
> +		for (i = 0; i < info->count; i++) {
> +			if (info->prof_name_list[i] &&
> +			    !strncasecmp(info->prof_name_list[i], "Music",
> +					 PROFILE_STR_MAX))
> +				return i;
> +		}
> +	} else {
> +		for (i = 0; i < info->count; i++) {
> +			if (info->prof_desc[i].id == AW88395_PROFILE_MUSIC)
> +				return i;
> +		}
> +	}
> +	/* Single-profile images carry no usable name. */
> +	if (info->count == 1)
> +		return 0;
> +	return -ENOENT;
> +}
> +
> +static int aw88461_load_profile(struct aw88461 *amp)
> +{
> +	struct aw_device *aw_dev = &amp->aw_dev;
> +	const struct firmware *fw;

Please use const struct firmware *fw __free(firmware) = NULL here
instead. Then you don't need release_firmware() anymore, which in turn
means you can remove the goto altogether and return directly.
See commit 1767b85125e2 for reference.

> +	struct aw_container *cfg;
> +	struct aw_cfg_hdr *hdr;
> +	struct aw_sec_data_desc *regs = NULL;
> +	const char *name;
> +	unsigned int i, address, value;
> +	int idx, ret;
> +
> +	ret = device_property_read_string(aw_dev->dev, "firmware-name", &name);
> +	if (ret)
> +		return ret;
> +	ret = request_firmware(&fw, name, aw_dev->dev);
> +	if (ret)
> +		return ret;
> +	if (fw->size < sizeof(struct aw_cfg_hdr)) {
> +		ret = -EINVAL;
> +		goto release;
> +	}
> +	if (fw->size > INT_MAX) {
> +		ret = -EFBIG;
> +		goto release;
> +	}
> +	cfg = devm_kzalloc(aw_dev->dev, struct_size(cfg, data, fw->size), GFP_KERNEL);

Use devm_kzalloc_flex() instead. When flex is not needed, prefer
devm_kzalloc_obj() over devm_kzalloc() (see commit 4dd10fbbeb9c, and
e.g. aw88399-lib.c and aw88261.c for their usage).

> +	if (!cfg) {
> +		ret = -ENOMEM;
> +		goto release;
> +	}
> +	cfg->len = fw->size;
> +	memcpy(cfg->data, fw->data, fw->size);
> +	ret = aw88395_dev_load_acf_check(aw_dev, cfg);
> +	if (ret)
> +		goto release;
> +	ret = aw88395_dev_cfg_load(aw_dev, cfg);
> +	if (ret)
> +		goto release;
> +	hdr = (struct aw_cfg_hdr *)cfg->data;
> +	idx = aw88461_music_profile(aw_dev, hdr->hdr_version);
> +	if (idx < 0) {
> +		ret = idx;
> +		goto release;
> +	}
> +	regs = &aw_dev->prof_info.prof_desc[idx].sec_desc[AW88395_DATA_TYPE_REG];
> +	if (!regs->len || regs->len % 4) {
> +		ret = -EINVAL;
> +		goto release;
> +	}
> +	/* Validate the entire section before writing any of its registers. */

I can't find this address range validation in the datasheet or the vendor
driver; where do these ranges come from?

> +	for (i = 0; i < regs->len; i += 4) {
> +		address = get_unaligned_le16(regs->data + i);
> +		value = get_unaligned_le16(regs->data + i + 2);
> +		if (address == 0xff && !value)
> +			continue;
> +		if (!((address >= 3 && address <= 0x1f) ||
> +		      (address >= 0x30 && address <= 0x38) ||
> +		      (address >= 0x3a && address <= 0x3f) ||
> +		      (address >= 0x50 && address <= 0x6d))) {
> +			ret = -EINVAL;
> +			goto release;
> +		}
> +	}
> +	amp->seq = devm_kmemdup(aw_dev->dev, regs->data, regs->len, GFP_KERNEL);

The devm_kmemdup() of the register section isn't needed: the section data
points into cfg, which is devm-allocated and lives as long as the device.

> +	if (!amp->seq) {
> +		ret = -ENOMEM;
> +		goto release;
> +	}
> +	amp->seq_len = regs->len;
> +	ret = aw88461_apply_seq(amp);
> +release:
> +	release_firmware(fw);
> +	return ret;
> +}
> +
> +static int aw88461_hw_params(struct snd_pcm_substream *substream,
> +			     struct snd_pcm_hw_params *params, struct snd_soc_dai *dai)
> +{
> +	struct aw88461 *amp = snd_soc_component_get_drvdata(dai->component);
> +	unsigned int frame, val, width;
> +	int ret;
> +
> +	if (params_rate(params) != 48000 || params_channels(params) != 2)

CCO_MUX handling is missing: in the vendor driver the 2308 inherits the
common default (0x1f bit 13, divided for 8/16/32 kHz), the same thing
aw88261 does via cco_mux_value.

> +		return -EINVAL;
> +	switch (params_width(params)) {
> +	case 16:
> +		width = 0;
> +		break;
> +	case 24:
> +		width = 2;
> +		break;
> +	case 32:
> +		width = 3;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +	frame = params_physical_width(params) == 16 ? 0 : 2;

The BCK mode maps every physical width other than 16 to 64fs, while a
24-bit slot should be 48fs (I2SCTRL1.I2SBCK, 01: 48*fs). This can't
happen with the formats you currently advertise, but it will once
S24_3LE is added; aw88261 has the full mapping.

> +	val = FIELD_PREP(GENMASK(7, 6), width) |
> +	      FIELD_PREP(GENMASK(5, 4), frame) | AW88461_I2SEN;
> +	guard(mutex)(&amp->lock);
> +	ret = regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
> +				 GENMASK(9, 0), val);
> +	if (ret)
> +		return aw88461_down(amp, ret);
> +	amp->i2sctrl1 = val;
> +	return 0;
> +}
> +
> +static int aw88461_set_fmt(struct snd_soc_dai *dai, unsigned int fmt)
> +{
> +	if ((fmt & SND_SOC_DAIFMT_FORMAT_MASK) != SND_SOC_DAIFMT_I2S ||
> +	    (fmt & SND_SOC_DAIFMT_INV_MASK) != SND_SOC_DAIFMT_NB_NF ||
> +	    (fmt & SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK) != SND_SOC_DAIFMT_BC_FC)
> +		return -EINVAL;
> +	return 0;
> +}
> +
> +static int aw88461_trigger(struct snd_pcm_substream *substream, int cmd,
> +			   struct snd_soc_dai *dai)
> +{
> +	struct aw88461 *amp = snd_soc_component_get_drvdata(dai->component);
> +
> +	switch (cmd) {
> +	case SNDRV_PCM_TRIGGER_START:
> +	case SNDRV_PCM_TRIGGER_RESUME:
> +	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
> +		WRITE_ONCE(amp->running, true);
> +		break;
> +	case SNDRV_PCM_TRIGGER_STOP:
> +	case SNDRV_PCM_TRIGGER_SUSPEND:
> +	case SNDRV_PCM_TRIGGER_PAUSE_PUSH:
> +		WRITE_ONCE(amp->running, false);
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +	/* Trigger may be atomic; all I2C and power sequencing runs in work. */
> +	schedule_work(&amp->start_work);

Why start/stop from the PCM trigger through a work item instead of
directly from the DAPM event like aw88261? If the CPU DAI only starts
BCK at trigger time on your platform, please explain that in the commit
message/code comments, because it shapes the whole design (the work item,
the READ_ONCE()/WRITE_ONCE() flags, the "active" re-checks after each poll)
and other Awinic drivers don't need it.

> +	return 0;
> +}
> +
> +static const struct snd_soc_dai_ops aw88461_dai_ops = {
> +	.hw_params = aw88461_hw_params,
> +	.set_fmt = aw88461_set_fmt,
> +	.trigger = aw88461_trigger,
> +};
> +
> +static struct snd_soc_dai_driver aw88461_dai = {
> +	.name = "aw88461-aif",
> +	.playback = {
> +		.stream_name = "Playback",
> +		.channels_min = 2,
> +		.channels_max = 2,
> +		.rates = SNDRV_PCM_RATE_48000,
> +		.formats = SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
> +			   SNDRV_PCM_FMTBIT_S32_LE,

The datasheet lists 8 kHz to 192 kHz and 16/20/24/32-bit data, plus
I2S/left-/right-justified, BCK inversion and TDM with 1-16 slots.
This driver accepts 48 kHz stereo I2S only. Please handle the full
set in hw_params/set_fmt and add set_tdm_slot, as aw88261 does (see e.g.
commit 1b92b0673d5e), and use RATES/FORMATS macros for the DAI instead of
magic masks.

> +	},
> +	.ops = &aw88461_dai_ops,
> +};
> +
> +static int aw88461_volume_get(struct snd_kcontrol *kcontrol,
> +			      struct snd_ctl_elem_value *value)
> +{
> +	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
> +	struct aw88461 *amp = snd_soc_component_get_drvdata(component);
> +
> +	guard(mutex)(&amp->lock);
> +	value->value.integer.value[0] = amp->volume;
> +	return 0;
> +}
> +
> +static int aw88461_volume_put(struct snd_kcontrol *kcontrol,
> +			      struct snd_ctl_elem_value *value)
> +{
> +	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
> +	struct aw88461 *amp = snd_soc_component_get_drvdata(component);
> +	long volume = value->value.integer.value[0];
> +	int ret;
> +
> +	if (volume < 0 || volume > 1023)
> +		return -EINVAL;
> +	guard(mutex)(&amp->lock);
> +	if (amp->volume == volume)
> +		return 0;
> +	if (amp->powered) {
> +		ret = aw88461_set_volume(amp, amp->profile_volume + 1023 - volume);

The value written to the chip is min(profile_volume + 1023 - volume,
1023), so all control values from 0 to profile_volume map to the same
attenuation (1023, i.e. mute). Adding the profile's volume as an offset
is what the older Awinic drivers do too, but aw88261 dropped it in
commit 9b2929eed4d2, since it breaks the dB mapping of the control (a
lower maximum can be set in the UCM profile instead). If you add a TLV
as suggested below, I'd do the same here. Also, no magic numbers:
aw88261 has AW88261_MUTE_VOL and related macros.

> +		if (ret)
> +			return aw88461_down(amp, ret);
> +	}
> +	amp->volume = volume;
> +	return 1;
> +}
> +
> +static const struct snd_kcontrol_new aw88461_controls[] = {
> +	SOC_SINGLE_EXT("Playback Volume", SND_SOC_NOPM, 0, 1023, 0,
> +		       aw88461_volume_get, aw88461_volume_put),

VOL[9:0] in SYSCTRL2 on this chip is linear, in 1023 steps of -0.0940625 dB
(unlike the 6 dB + 0.125 dB split on aw88261, so no "/2" is needed).
That can be described exactly with DECLARE_TLV_DB_MINMAX(-9623, 0) and an
inverted SOC_SINGLE_EXT_TLV, instead of an untyped 0-1023 control.
Also, please use the same control names as aw88261 ("PCM Playback Volume",
"Playback Switch", "Profile Set") so userspace configs carry over; see
commit fe9dcf5f6503.
Finally, again please no magic numbers.

> +};
> +
> +static int aw88461_event(struct snd_soc_dapm_widget *w,
> +			 struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
> +	struct aw88461 *amp = snd_soc_component_get_drvdata(component);
> +
> +	if (event == SND_SOC_DAPM_POST_PMU) {
> +		/* The I2S source may not start its clocks until PCM trigger. */
> +		WRITE_ONCE(amp->enabled, true);
> +		schedule_work(&amp->start_work);
> +		return 0;
> +	}
> +	WRITE_ONCE(amp->enabled, false);
> +	cancel_work_sync(&amp->start_work);
> +	guard(mutex)(&amp->lock);
> +	return aw88461_stop(amp);

Do you even need an asynchronous work schedule in the start logic?
See commit caea99ac809d for reference. Furthermore, I'm not sure why you
need WRITE_ONCE() and READ_ONCE() in this driver, considering that even
the awinic drivers that still contain an async start option don't use these.

> +}
> +
> +static void aw88461_start_work(struct work_struct *work)
> +{
> +	struct aw88461 *amp = container_of(work, struct aw88461, start_work);
> +	int ret;
> +
> +	guard(mutex)(&amp->lock);
> +	ret = aw88461_active(amp) ? aw88461_start(amp) : aw88461_stop(amp);
> +	if (ret)
> +		dev_err(amp->aw_dev.dev, "amplifier power transition failed: %d\n", ret);
> +}
> +
> +static void aw88461_cancel_work(void *data)
> +{
> +	struct aw88461 *amp = data;
> +
> +	WRITE_ONCE(amp->enabled, false);
> +	disable_work_sync(&amp->start_work);
> +}
> +
> +static const struct snd_soc_dapm_widget aw88461_widgets[] = {
> +	SND_SOC_DAPM_AIF_IN("AIFIN", "Playback", 0, SND_SOC_NOPM, 0, 0),
> +	SND_SOC_DAPM_PGA_E("Amplifier", SND_SOC_NOPM, 0, 0, NULL, 0,
> +			   aw88461_event, SND_SOC_DAPM_POST_PMU | SND_SOC_DAPM_PRE_PMD),
> +	SND_SOC_DAPM_OUTPUT("OUT"),
> +};
> +
> +static const struct snd_soc_dapm_route aw88461_routes[] = {
> +	{ "Amplifier", NULL, "AIFIN" },
> +	{ "OUT", NULL, "Amplifier" },
> +};
> +
> +static const struct snd_soc_component_driver aw88461_component = {
> +	.controls = aw88461_controls,
> +	.num_controls = ARRAY_SIZE(aw88461_controls),
> +	.dapm_widgets = aw88461_widgets,
> +	.num_dapm_widgets = ARRAY_SIZE(aw88461_widgets),
> +	.dapm_routes = aw88461_routes,
> +	.num_dapm_routes = ARRAY_SIZE(aw88461_routes),
> +};
> +
> +static int aw88461_probe(struct i2c_client *client)
> +{
> +	struct aw88461 *amp;
> +	unsigned int id;
> +	int ret;
> +
> +	amp = devm_kzalloc(&client->dev, sizeof(*amp), GFP_KERNEL);

Use devm_kzalloc_obj() instead (see above).

> +	if (!amp)
> +		return -ENOMEM;
> +	amp->aw_dev.dev = &client->dev;
> +	amp->aw_dev.i2c = client;
> +	amp->aw_dev.chip_id = AW88461_CHIP_ID;
> +	amp->aw_dev.prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
> +	/* Play at the profile level until userspace sets a volume. */
> +	amp->volume = 1023;

No magic numbers please.

> +	ret = device_property_read_u32(&client->dev, "awinic,audio-channel", &amp->aw_dev.channel);
> +	if (ret && device_property_present(&client->dev, "awinic,audio-channel"))

Why not just if (ret) here? Currently a missing property is tolerated
and the channel stays 0; probe only fails if the property is present
but malformed. The binding's required: list includes "awinic,audio-channel",
so refusing to probe when the property is missing is legitimate.

Notice that the existing drivers don't really do this.
aw88261 completely ignores the return value and aw88399-lib.c quietly
falls back to a channel derived from the I2C address when the property is
absent for interoperability with HDA/ACPI systems, but I wouldn't
recommend copying these patterns as-is.
At the very least, some dev_err()/dev_dbg() calls could/should be used
here, similarly to aw88399.

> +		return ret;
> +	mutex_init(&amp->lock);
> +	INIT_WORK(&amp->start_work, aw88461_start_work);
> +	i2c_set_clientdata(client, amp);
> +	amp->aw_dev.regmap = devm_regmap_init_i2c(client, &aw88461_regmap_config);
> +	if (IS_ERR(amp->aw_dev.regmap))
> +		return PTR_ERR(amp->aw_dev.regmap);

In probe, use dev_err_probe() instead, as you do right below (see e.g.
aw88399.c or even its HDA driver).

> +	amp->reset = devm_gpiod_get(&client->dev, "reset", GPIOD_OUT_HIGH);
> +	if (IS_ERR(amp->reset))
> +		return dev_err_probe(&client->dev, PTR_ERR(amp->reset), "reset GPIO unavailable\n");
> +	ret = devm_add_action_or_reset(&client->dev, aw88461_reset, amp);
> +	if (ret)
> +		return ret;
> +	usleep_range(1000, 1200);
> +	gpiod_set_value_cansleep(amp->reset, 0);
> +	usleep_range(2000, 2500);
> +	ret = regmap_read(amp->aw_dev.regmap, AW88461_ID, &id);

The chip has a DVDD pin, but no supply is handled (aw88261 enables "dvdd"
using devm_regulator_get_enable()).

> +	if (ret)
> +		return ret;
> +	if (id != AW88461_CHIP_ID)
> +		return dev_err_probe(&client->dev, -ENODEV, "unexpected chip ID %#x\n", id);
> +	ret = aw88461_load_profile(amp);
> +	if (ret)
> +		return dev_err_probe(&client->dev, ret, "amplifier profile load failed\n");
> +	ret = devm_add_action_or_reset(&client->dev, aw88461_cancel_work, amp);
> +	if (ret)
> +		return ret;
> +	return devm_snd_soc_register_component(&client->dev, &aw88461_component,
> +					       &aw88461_dai, 1);
> +}
> +
> +static void aw88461_shutdown(struct i2c_client *client)
> +{
> +	struct aw88461 *amp = i2c_get_clientdata(client);
> +
> +	aw88461_cancel_work(amp);
> +	guard(mutex)(&amp->lock);
> +	aw88461_reset(amp);
> +}
> +
> +static const struct of_device_id aw88461_of_match[] = {
> +	{ .compatible = "awinic,aw88461" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, aw88461_of_match);
> +
> +static struct i2c_driver aw88461_driver = {
> +	.driver = {
> +		.name = "aw88461",
> +		.of_match_table = aw88461_of_match,
> +	},
> +	.probe = aw88461_probe,
> +	.shutdown = aw88461_shutdown,
> +};
> +module_i2c_driver(aw88461_driver);
> +
> +MODULE_DESCRIPTION("Awinic AW88461 I2S amplifier driver");
> +MODULE_LICENSE("GPL");

This isn't required, but if you want you can add your MODULE_AUTHOR()
metadata here.
