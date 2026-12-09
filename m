Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BA2606A32D
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=GaK78Gt2;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=rk2jHR0G
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 1B20D60249;
	Wed,  9 Dec 2026 17:58:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 1B20D60249
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796835526;
	bh=zjhyWdYkSQ26KpV380fEoRBigvnX+0QboADt+Bn7+F8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=GaK78Gt2JAToZBUUETk72f0PQHuYWLgw0lwTHWnOTCUgsZTjhdQXXcN0h+ZhIN433
	 GTZN7g8VJPJ7jUWTrB/sTOVegBAxBJwJtRl7eUHz77E4/p0FuFF+rUGIiQp+VR6L1Z
	 sb7WdVNAruPQoJWPuFDrA3lY54KuDBUpaa2Ha5rY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 29363F80604; Wed,  9 Dec 2026 17:56:25 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4EC8DF80798;
	Wed,  9 Dec 2026 17:56:25 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 28B24F80518; Wed,  9 Dec 2026 16:03:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.19
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796828579;
	b=QTA6ZuAM3W0c6Wv66+TpoxDh4hmGNcmZaeNAIedHWynpNCw7jZYkBpip6ASdoSg3tSXe
	 WUzHLtIE43QhLkxj0XHWQOZQawn2YwgyyT/5o9j3fD/PJXR+fFnPdByuzL3enwxSh+R8e
	 S9gRbpaE1Mmyw/pbamLgLZwg95JnniOAEdVj3dz84rk59xUZtVcJ2qvT6YAyTxJVWWgrS
	 SZBbsDp8USfAcEPIee2FbFNHzoXhso0NUufQDLlqN6A/B72HgHL89SRoF9CpPF8srcD3n
	 jSq3QtMFqUPE3s1KvYzQkrnQTk6DyPTmRUYXchLZ2O00tp6GIR+xJvnmHGu1Fvxu5PA==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796828579;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=zjhyWdYkSQ26KpV380fEoRBigvnX+0QboADt+Bn7+F8=;
	b=Qc+3X3wt6EnlByeHDhtuWzkrNjKrbAqCd3IvVYhxB9OOzHwh6jlMX/Ob2RoJCSpS6DSY
	 3aIGnne/pl4jlOgtj9C5r+/HMQE9MhvOaeOtWumc8sZv1rkMKNfvxEfpqy28JTYTCbCam
	 HiC3+c2DFTn2+zrlMWUAN53uQXQCgVuOVWROizFulVB7SFe0xRyezgaX+6YBdITCrnrtl
	 82A/EMMApk0n3kXS6sgX2UhLjw92ApyK8GFdZJow0VwNEJHRtCeQl58aby7UjqLHpCuLm
	 bKsclf9jg2dfgMezNjx9que024NH+RPeEFyGxbbgWqapXq56ZF8Ue6YCZXjnlDqot2g==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256
 header.s=selector1 header.b=rk2jHR0G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.19
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azolkn19012019.outbound.protection.outlook.com [52.103.10.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 14D85F8026D
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 16:02:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 14D85F8026D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256
 header.s=selector1 header.b=rk2jHR0G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R9CZwTpyG6RvrOy5qnwyjqEzKHQkkdS0QXHGhci6LTu9/2vWZ/eJQgis45dss63+4DG/CzkRMkCPK82D88GX08UkZaF3UGpKs/5fljGM+3/pVHQsyIyU+0Bd1brzyvJYvsvWBwvsvFjm+XAwBL28gOlxj4r93Bro4AuT46UGNBaj569zLaCh6CF4K1DlXdhnWo1ZB9JakidAGkSnNpUs6xzYPQ/LC89V8rAxj3bfIUhK20vsHfQYhqAtggcJ3VCxS3gi3GayOpR4FHWpJWoL113UWRzkqZK/Z1bWSec77GMFuxBMDOidxLHkiRfooZ92yRHLuW5GuloBfo2tzdZ5dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qt/Bb641/lLfqq3MN6oIDOlbe6G2ZmwtQfFQETM9vxU=;
 b=VKWDS6hYZNeedF2+bwtcx7VpeSWOHd4Uzf8YdSj//z7OU1WRwQ/hiBsUOFk0Gw3t2OHUoeQ/0wexG1C6IJNfnzWNi5xQKG6Xg9HJwQlRa2rgU+htnLpXabVsXMWvOY88dKkAHZ06WQatRVRCsqGKyK9UPwkdYJOnWjnNESRWJaMfe8/pDDx7y9Uj5Kv2m8a8x3/CzfG5fMiEJpQ5WpVrHsUyHsqjOOWzNV4hmdvQEOanZ78Ebg8q7CF/fD9DHtQydqoEpn28rdUbAkcVj0MpP7N9P+RPZcEldp52WAIe3bnMBaPdUD8xA3VTjb1gJ6hA5UJGXW6fjGV0g5cj3f42iA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qt/Bb641/lLfqq3MN6oIDOlbe6G2ZmwtQfFQETM9vxU=;
 b=rk2jHR0Geyws4+tlhddKWn16fqqD9aJyQqeRdwliLcrIAuQ+ZyaUzgtooYahjT0OnuBE4rFgNJcNtNfs+lu4kPdUyS/2vSrCcfPDcXkC/ef2m0kigO8WX70IoAnlkhyzRiM0+RJYPyeAqFwaKY5LGhw0jFcSqbCkihFCDA/IrOqQLxDOc5RzQH70Jwlvpl7LFtgQDNGIl5Rm7RY0xoP+59z+IF5hIaTteUYIicQVYErOFjUHjU5wKVqCBqZUluInMHopvnzs0eBy3oFD6BTBw1PvjmyNWjXS3MQrX577QC5dFDtEDXnRZQhNdF2EGRY1F8asTx20CKfvY8uf1T+0SA==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by SA3PR19MB8166.namprd19.prod.outlook.com (2603:10b6:806:394::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:02:47 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:02:47 +0000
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
Subject: Re: [PATCH v3 0/2] ASoC: aw88461: add the Awinic AW88461 speaker
 amplifier
Date: Wed,  9 Dec 2026 16:02:34 +0100
Message-ID: 
 <SN6PR19MB23034C28CA28448103776330FC552@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1P293CA0011.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:2::20) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID: 
 <20261209150234.31881-1-marco_giunta@outlook.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|SA3PR19MB8166:EE_
X-MS-Office365-Filtering-Correlation-Id: 0699c0d9-0750-42e1-7cd6-08df56057b49
X-MS-Exchange-SLBlob-MailProps: 
	RlF2DIMZ1qUreO9dOhET7cya/2blvFTR+Nd4bpZGWDirHgXmbr8EdMv4jQvxz50KGboWsXQiOIR/qc1gak4SAgtc0KrJrZK2QL+f7eDI/6hLTp5++EFTdfUXj4QvptxWoce0pqDSa44xmGPDV9OFEBgc7uqIBuMqx+Seb6hVyew4duXAzpZtSJVVLikWTZrt/aGCKJjd28UjCMfq3Xv7EytSn5hKy08wCYIkc+5+hgEsyEYgM95UvOKui7d4mOn1SWaaKFMsROaMT+FRiuG9ILhZlOTFWM5mDY6YE8vh24DF9lxCo1V1s8LbTM61eiDcacEityLWeLq93/wx2u03HBdBgZrMXyjbVq0McHgWAHY36WEsJrW8T9iYtsRuwM4UGi4e9YZCYc6ZhPkKtxLDSS1L7NS+MkXzBEnNnC/6R0PcKPBkunLhuVjnO/6O3bZLtMxKBfb6/gYDLAIxloLAHLxxd3mEV6KSoOoIfA2lX3TRzaqPoXnPttqIDbqCjxYp81vnHXxnuJhfFyXFbvG2YbZS72w9mbIveuHmRETme6xgTqQIUhwlnHMVm0jjgGJT6ewZwNaI0NNYYM6T48ax1iPt39bnktLUZa290fBd+nu2JpwznwYLEqcfHHJCVjXA1mlw4J6ge8mmHFXZGWJ8C96qh1SNja0WNgtUDwhIiuWhBRz0LSQHvcHO44AFM8VEVCKQNwWcZoPijVrky10/4uufZ1+2Igq/v8DAgHU58bs2mqCX/eyT7LOLEwMUuSnttOcYkx343woSpzpxjtLVPVcSiOVOr5euiXv0CFAKvPuuYenJgKZM26vHSktrypb3Eb1xbSiaBRuuE/zylJGcsB9/y6legfAK
X-Microsoft-Antispam: 
	BCL:0;ARA:14566002|8060799015|260925184616899003|15080799012|5072599009|23021999003|19110799012|41001999006|55001999006|24021099003|4140399003|25010399006|440099028|4302099013|3412199025|1602099012|52005399003|40105399003|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: 
	=?us-ascii?Q?YFWjXl11rBNNYBeuDMMNi3TyRxtTGEh2hC0UtC6i+hG18Tqsshz3oYiXAyKT?=
 =?us-ascii?Q?Ely2RJnrjOHC6gT+beZPgEaL30qRnyMh927WyAE/IhGlJ9bUQ2Fv5PX6zBy4?=
 =?us-ascii?Q?jPkOCG/GR/m3nk0yv94Z58LzYbaLLeKbfiE9kLJRBLWeSjaLHensQralBdTq?=
 =?us-ascii?Q?Yjbu0DSSktlN+Xu1UxBculuDkk167T/3HDXoCM5VBJlqHZZ6l+/nSfhG6kvF?=
 =?us-ascii?Q?55CxBnA4VEhgM/N4c+UEpvzAdgpu8zYaddXwegbr8ST5fQULx4lTGtJYf8XT?=
 =?us-ascii?Q?Xj9loa2c5/wKONT6Z49gJsab0DEQEXbHtcOET7iLmy2bg4DF7eMnZmFLuTP3?=
 =?us-ascii?Q?iWQkpmYpMc98BtjP9CBObEWJYYkNSJf2gdKBebfkhGw8okFrmnKCukLFV7fn?=
 =?us-ascii?Q?ocePqHn9s6eeVQiVjOpszPQ4fEIG0P8AlO1qOj9Uy7Q5Qx3L2mvC+UmATFlK?=
 =?us-ascii?Q?QgnntvJpywSNZtGefeWqZrhH6V4hv8+/63fl/wHO6ydT8WEboYvOI8nmg+hb?=
 =?us-ascii?Q?5Ht9kLax8ujfNdMILhjkIbLK7ENTxyNVf81N63jJR8R0c9LHY+AI1Jdv7cTv?=
 =?us-ascii?Q?HgQue4Vsd+JbqOMXwppul4sduHDtPNjw/E6jYGZmQVpo24oBBLHM7fxe1BAy?=
 =?us-ascii?Q?xA23UVWJXnuENTJhdJqU2pFpuEXhJRsjdzQDutHTR9FISI+O3nv9gmY9FVOI?=
 =?us-ascii?Q?mUvREEmQEigNMG5v00FseZmfnH3znux4mFab9AoWpePF1nRDOQ5lZhgvcVEl?=
 =?us-ascii?Q?L1RxEzTtu/gay4kZsEL9UohpEZN3PM1z5FKqr0Yb1ZsYHGuDrjXUIok3Jiox?=
 =?us-ascii?Q?ZD3AsW/+4tLyc26xrOvi55iPJKSVE+6jXvQqmP4Eu8qeHjb2M9scPUX7bKp+?=
 =?us-ascii?Q?cMLhx3kWu8T4sZXMtmC8/pCYyFWLADtK9+i6W4Oj/49ag9DsA1ag/Fv2+8oM?=
 =?us-ascii?Q?zozvm6cEv8o2WcZvdFLhhdCZc/iIPxusmguFOOZ2sE5fB/rGzbc+4xiVC86e?=
 =?us-ascii?Q?WAuS9sbPFZIVJgYTtGQaUjD49XVbuu867nrOKi2P8mNE3T+VAUTb4JJcOmDP?=
 =?us-ascii?Q?JIotU6Tg?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	=?us-ascii?Q?aUWVq1etQ+buxF+voABCLOb0SUTsvHAIJ5bEN4uFKrR4trNyIwfdpTXVB36B?=
 =?us-ascii?Q?J1WkdIO6itdBd0vGm/R92SwTHhOXtOKbHz8c+pSVDruyxzZPa2uvoiNKOZ6B?=
 =?us-ascii?Q?daG+Wrdfd3jei3RZ8FEZ7EK026OS5V4OnmkKCJvJAapGdKoSz48fLWvOmcfS?=
 =?us-ascii?Q?WGF+uB9ixNnPuTjLnVvGfvyOB9iumwh2DO8Uv6uNbxhsaIhRSCQl77PCkLT8?=
 =?us-ascii?Q?JrYXrKczkuGrMf70g945pqa0/n0if/keZn27+ZT1Hdh+DuuZze7TqFlABQfP?=
 =?us-ascii?Q?ut7hq+yI9hFLXa2BOF7KbtF3piTlRr5oMsPYNRGpkS5BRX0VfvAEGIf7UHo2?=
 =?us-ascii?Q?pD6pthtawh6hlMk0+d3nasrLgLSnhnJLHXW5pSjy76QDvxvUddZbWANGRzkk?=
 =?us-ascii?Q?V9PkxL3BK66ig2Xhb2+7eCrTAwC29Oeh+bBn/U1tHhPJ1alIyVj5zgH6GVB6?=
 =?us-ascii?Q?kszNPhLiiEvh9vfIaWQWMY0sHvu+eqE0LCgssLwgYx0Ex7OKt0DOvSwS29gB?=
 =?us-ascii?Q?nvre4R5DOCgOevz47mUqZrGxihuT3AumXaQHwWCDbJ+Nfw4PK1fddIdZLtPV?=
 =?us-ascii?Q?lW4DPh3PO2kPga0ZO0jID+NDsXQNrLNci5PFzJetIX5ZiExSgcBhLsbySQ6f?=
 =?us-ascii?Q?KSjkpZVs3Z7GkWabrU4EnPP0fyBlxByih772wMcUqwkkJi2TgLsmnj0du0eC?=
 =?us-ascii?Q?2YDXXw2cJvqcVZXr2rta7aLbI2h/yUS4FYTdhEsgNAQpWo2pjsn8fgm73g19?=
 =?us-ascii?Q?QfJdGL2CZUOrd9AiVO0yLpi7GOB7AQMMIsb8vH/LH46cjT/c9/CA2DSrUR40?=
 =?us-ascii?Q?6l/ts4pXNCLjh15SsBF0PmAh72Du44DsSr0f6sSbWMy7roMYAjnl3WC+6RiL?=
 =?us-ascii?Q?MLxhGuB2LwU++UzjlZpB2W/BXi/X/buZhgg4nTQ3boxCFCYslk3uK099UC6V?=
 =?us-ascii?Q?fHNI6i+Pn9uG81yw0qJlDyDkC30+LF/xfsqOTTn1wGaEbEkL7JU1fKSpZh4a?=
 =?us-ascii?Q?rUdgkSduBtTuWHM9/s88RWH6oHR1iZcKHsYlKOfdgLkZjtq6WyP8kiGY/e7M?=
 =?us-ascii?Q?RB16lEyhup/98vZ34oA/KbTBSHmmeaefMS8jiIVoQHbvIjt/GuH4EV8re8y3?=
 =?us-ascii?Q?hAfJX5LCKkHbVB5zphHOmSDip0RP3pJ+J0HKiCB18Esdxcg1Ko8qtdEzftDh?=
 =?us-ascii?Q?BUT4kRekHyRag7f8x0eDpV9qF9jMCz4gsLj+X+lmlGwNpY1w3L/pRmsDA1op?=
 =?us-ascii?Q?6I7aNeT0LHsUrQ4sn4orBrQVRvXgQL4k6lDlWFBUdkKIRRfwXfIW9fuZagLh?=
 =?us-ascii?Q?EwcwxKudqalM13UvzjO8mzyaILp9jkjIPfKeoj+8ioAXQV5LCw9cJEuXvjTX?=
 =?us-ascii?Q?GgrsT9nu+LLpQGfZtQ72nMNeHEqV?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 0699c0d9-0750-42e1-7cd6-08df56057b49
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:02:47.1211
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR19MB8166
X-MailFrom: marco_giunta@outlook.it
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: TILHS4XYQZBWGVKUHQKDJOWKGW5Z6YPX
X-Message-ID-Hash: TILHS4XYQZBWGVKUHQKDJOWKGW5Z6YPX
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:55:41 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LWWIOSV7I5MQUQYIJHY7U77XSPYUYETZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi Qianhui,

Thank you for your contribution, and sorry for the late review; I had
started drafting a review but didn't have time to finish it until now.
I will send in reply to each patch what I'd written so far; I see that
Mark has already applied the series, so please treat my comments as things
to address with incremental patches on top, rather than as a v4.

Two things I point out are actual bugs and should be fixed first:
* AW88461_I2SEN is BIT(3), which in I2SCTRL1 is the top bit of I2SSR.
  What you have now works only because 0b1000 happens to be the 48 kHz
  code as per the datasheet, and will break as soon as other rates are
  supported; the real I2SEN bit (SYSCTRL bit 6) is never set.
* hw_params() and recover() update GENMASK(9, 0) of I2SCTRL1, clobbering
  I2SMD and I2SSR.

Please also look at the mixer controls soon: the "Playback Volume" name,
its untyped 0-1023 range (whose bottom part currently maps entirely to
mute) and its direction become userspace ABI once the driver is in a
release, and changing them afterwards becomes problematic.

The rest is lower priority. In general, the driver diverges quite a lot
from the other upstream Awinic drivers, in ways I don't think are really
justified by the hardware (for example, starting/stopping from a work
item scheduled by the PCM trigger instead of directly from the DAPM
event). Based on the datasheet and the downstream Android driver
(aw882xx), the aw88461 (PID 0x2308) is very similar to the aw88261: same
register layout for SYSST/SYSCTRL/SYSCTRL2/I2SCTRL1 etc., same soft reset,
same ACF firmware format, shared code base, and so on. For follow-up
work, I'd suggest aligning the driver with the upstream aw88261 one,
using aw882xx (in particular aw_pid_2308_dev_init() and the common
aw_dev_init_cmm() defaults) as the reference for what differs, and
giving precedence to the design choices in aw88261, as it includes
several improvements and fixes over the original downstream code (most
importantly, Val Packett's rework to make the driver better participate
in the ASoC ecosystem).

One exception: please keep loading the firmware in the I2C probe
(similarly to aw88395), as you do now. aw88261 loads it in the component
probe, which runs again on every card bind; Arina Kharlamova's series
fixing the resulting leaks across the Awinic drivers was applied a few
days ago [1].

Of course I'm not saying the existing Awinic drivers are perfect and
that you shouldn't dare mess with the status quo; if you think that
doing something differently for the aw88461 is justified, that's fine,
but then please explain why in the commit message or code comments.

Finally, a general remark for the future: you sent 3 series in the span
of 2 days. Please don't do that. Sashiko is a useful tool, but you don't
*have* to immediately act on its feedback; please give actual humans time
to look into the code before resubmitting, unless something is seriously
broken.

Best regards,
Marco

[1] https://lore.kernel.org/linux-sound/20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae/
