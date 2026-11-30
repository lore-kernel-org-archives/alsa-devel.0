Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40685606A31A
	for <alsa-devel@archiver.kernel.org>; Mon, 30 Nov 2026 23:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=GOSHHF9M;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=THAsvCU2
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9612D60212;
	Tue,  1 Dec 2026 00:19:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9612D60212
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796080753;
	bh=f+2DBzb9X4J1O6BLmGwAX+aHNybXUAkB3uucSJ0dXuw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=GOSHHF9MUhWNEcx6Md6O2sI+0ozRApXdWfT4GRAYTfUh4VBWeJm/9R1N4ozCE52h8
	 Vxncb1iCpRv085OVpfxjNdQuDxDLwpXEH5W7eyYfIHxe4UrngCqp+UESvHvsvOOBlk
	 KQ9coyt962iYBxw8Y82RwCgCrg6ZsZ1Ng1wKVjfY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DFD6DF805FD; Tue,  1 Dec 2026 00:18:39 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C81EFF805FE;
	Tue,  1 Dec 2026 00:18:38 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A8C03F80537; Tue,  1 Dec 2026 00:18:30 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.27
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796080708;
	b=E/8OFj2zRQIrvYDzETu+6cyRD6P30eX60uFFntMqAR6krFxfMEE+P/5SGvFKXpf8yhd9
	 FzTKuwXJDEcNQecoBHUfH8m6L7gUlhUiHnjMhx1lu5s/fx7Yuf2ovp5VKDA5DA5JA5hJe
	 BvcNI2OclsznMSMDlyo+xpI3x2D+lTJgCiZupIKXUiEmUm6KJd9ayKjNAsHPKIe1Apw3g
	 +5f4u0fhtHZu7IzN0DcDtVIIS5crzLtS2exqIn1NsRIQp1QicqXRQCxwyozaWTBsMzoO7
	 eTZHc2+YHKTMdhWrJPGwshLmTB6wf12fa0+fwQbqlNE1vPBnTELeb/5+Q0CljYCRhzw==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796080708;
	h=DKIM-Signature:Message-ID:From:To:Subject:Date:MIME-Version;
	bh=f+2DBzb9X4J1O6BLmGwAX+aHNybXUAkB3uucSJ0dXuw=;
	b=jINeB/2cg2GiVxfRKbtRSqOP+p++Sw4paGMDR4LrQEMp9OB7EyDQfxkOVK/lBarI+R/Z
	 jyBhQSj9hzgTq4diEIH3dQPcQ6i8gH1riJ+cLgpOlqaev6mSBDHbWtu+o0Y5TlhzqKBYF
	 kdqVt6/9Nggmx6Im1hMGheTSWm96ccv4EU6h9KeDrkpWX1NQN496LUSmWpdDkYMIM4br4
	 K+1FFoz7QPZ8QE+paoiB4/kqj2Z6hnz72BDahfIeWnG4muMPjAQzuw9rjKTPBWACTBN3G
	 4akggYUlybfRwLu7pwHgPX4fFIbMzdfVLV6XL2wTJxrF0a8/WrFG4AMvki6WpvArVEA==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256
 header.s=selector1 header.b=THAsvCU2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.27
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010027.outbound.protection.outlook.com [52.101.229.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C009DF8049C
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 00:18:26 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C009DF8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256
 header.s=selector1 header.b=THAsvCU2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kec0JGfupB19bbL7n8LsIGBQh4/f1TO+kJfgNckWF61ZHMqIjgQRHcs8VyjdK75uq89XLzwZAcNrd96OuoskwWlRPtTPzKU6T2aFN1Kx4G170pjct1Wr+uu/mM+2aPwd/YCDY0sGsWRQm5hWpT5cSKKaWa4chFHjKEG9f0jq9n4Rh6mp+Q2jGaxCF9PyurmkwAf6DwvZ2G4jadkHaB8i8ZPfrib5l0luMPU7KnVUeAfPWrEYfT3BUvSIc0K4ISsz57AGAwkXOpMKfkBJfHYRegXR8fqUij2yAr5HaBkfYJmGK/0kawwAU5wXaqOoafNMKHAMfAMddGoYkgDVtek+OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=syUhGrbQayKu2BHiaVfZe87/oDZ+Mo84jPJXRaXNVoE=;
 b=qQYHIwDhwqYEwnzKV/wgdp+bs/WMW8hRFjeSQdNL3S4sF1OFIc/74uFchb7voOeoDjH8UylkMnKsfvChzbUtZgn8zUV7exX0jX8pZ8NGlwYjioMXhQ6NHojQi8glTfHGSuL5HUdFphPMH0Z9rk/B2z5Mdav6vn8g9C6sMjNk0wEKhGxLKA0U+6+6dddGK2w7MRH03SZ2W/3cPO+2/Kb7FRCyW0FB7li6HOokIMaG1k3iWEnEkisZUG5Kvyr7x4FnFmstlzhjI13fKQR5sP1HoLgrgj9WC/HzaWOywWfB7wWFuRSNFvQzBX1+ef/7i/KNEAFNb51y2CqnfwnshnQuVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=syUhGrbQayKu2BHiaVfZe87/oDZ+Mo84jPJXRaXNVoE=;
 b=THAsvCU2hy2AsY3cEZKc4lB1tJKlWF3qFvsLa+on/Htd93Cwld50m43Xjq5c+V8Y4i/gNaLhM3TLxgqPI7NIieqYMbTXV16vhnT8nO5izW+GCHq5l1sUE9Ppq/lnzHIWvqpbaWx4UOSQqFv3YGhw9Yob4Zh6QU2N/Lhq/UQPwug=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB10260.jpnprd01.prod.outlook.com
 (2603:1096:400:1d6::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 23:18:16 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 23:18:16 +0000
Message-ID: <87zeupq56w.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>,
	Ravi Hothi <quic_rhothi@quicinc.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Takashi Iwai <tiwai@suse.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to
 18
In-Reply-To: <20261130212258.7376-2-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
	<20261130212258.7376-2-srinivas.kandagatla@oss.qualcomm.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 30 Nov 2026 23:18:15 +0000
X-ClientProxiedBy: OS3P286CA0085.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:1f6::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB10260:EE_
X-MS-Office365-Filtering-Correlation-Id: ac9aa143-d795-4b14-6da9-08df4f38366c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|52116014|376014|38350700014|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 
	88N+re6XKBt2omJgWciYzWcBjfWKN2x7BKgOLrA7Lp+m1GAmH/v0/kRALTpNEKAy6uiQXfCVuWHhmsQ2wuXxr4Qindpvbh/o9wm6RwD3Mq7L+rV2nx8HGlYUtvlEPYSH5au0N34ta8ASUOc4ieSisLfYyBpKE5QFa5OtiaiLAiyqI8nybJWFZ4dGhGhdF6RIIOHWsO2c7i9XAzijCxk2HTGywHyr+BSWiY+GvkRGpE2phe+LF728lIKlKRW1bfyh9+NP5423F7OW5McnfwVhrxqfHdLHbGXH4Ks14VLQzqj7OTRhGtr6EthtbVcbcgg1UDNtVhYi2CDH038zz8WoKuxeLXmuUCWUZD830xuVdNfuOwU7vxF9AhnnhRv8DaqrUrgYeFvwKidx3gyk6qrikF2o1bvyzsYTex86xnXwye8cyI0A3v0vBzB79AVCMzMnEEEqWv92JObVTWPi/Uz0tRPKa9z1BdWauLJBEurIC4lZVpd/nk/A6eQirwHNFu+96izw+yJp/sM2V6CGtHi2w4PtRC7dxA8BNXFibKi2aHpBrm4CsXkAwEo4IEtemk3XTcBZwriNHaxKo2VphOvspy3Q6xx19UNRh5JNqc2X9EmCB3mxjNSffhPdGWF2FOk/YDAO5Uy1cD/NnnHGHxB2E93Y2mXnMV+Hh6aXgOPmvKwgeajiIEZpmBl/zRnNjpgdbQWIQ1ea4k5VE+LLxdHtj8HNuzX0NuCCgBrGHzt3rJs=
X-Forefront-Antispam-Report: 
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(52116014)(376014)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	=?us-ascii?Q?4CaTGHCyYIT53pElhHs8Pdh/dhrqD3y1IJxrDZXaGAGF3E+DB3Oxebce8v7B?=
 =?us-ascii?Q?HMW/iZZC3+u1/3q+ZF2AnVB60+I+CCxqY3a3HhFNYgnIdYiRbAhp+m9dlWBL?=
 =?us-ascii?Q?Pt1WFBpoqbULrEO47vRQJKBSlgFsDwNivooOSLBMc+FWxX+P0DxSz+QHeQ4E?=
 =?us-ascii?Q?q58lBQH3swocNDI1lhtr3H+Gc/8/JcjS88JtuvUdylImkledv5fDJcK3k2iq?=
 =?us-ascii?Q?756xOYih3LAn41DMrw3GARPlhx5oesCFzUh9AbOIdyVzmPRZ9Uiz2XOGDEc7?=
 =?us-ascii?Q?0AbDflJLEQAeiR1ZmEPsF6UVN5F7DgHB09Gf3lNpqTyU50LuWPko0X8mYrOA?=
 =?us-ascii?Q?x+GMyVLWi1YWo5pZVQub8pOAooVwNPpElzZm/Ah8XmcTFAim5RdO5QKPtNUP?=
 =?us-ascii?Q?eWYAFBSjHo90vah5oQiJc4Nl4fmI8UxlepBUfEl9LrfkPvRhNZ+CDL6SK+UU?=
 =?us-ascii?Q?KhZJeNCC0hThbh9Msuxv4AqG9VNyyhb93/sUnKI7Mm2EYBNrQ9fjcMD5s877?=
 =?us-ascii?Q?HLGXOJNEC3lLj2PswvSyQ2zbE+3pJIHc/Mu+sLOc3cCTUkXAN1JL/3k3VOQ3?=
 =?us-ascii?Q?uxxygl4yFP9LuWXO7K/5SGJFXPiNNO7anH+J7EeTWq4Z+EKT2e9bLtY40Rl5?=
 =?us-ascii?Q?19WCB3DvzLjfY6gXTvuRViphHGlPBt3JmEiYNG4gqojj+mBPGaiTFRF+VQDU?=
 =?us-ascii?Q?AYdsi9aELneAeMhO3vY0kT/3VKvZlQgQJNWp1kZlRDra0ZDQC0WQUE/8YqQ+?=
 =?us-ascii?Q?jtP6C3GGJAp92z5toBgUJP9fKxKEvxUTlcaC46W9Gs3ONzVG19ChW5qDSBke?=
 =?us-ascii?Q?TJwjxxyczuHNfKtQxnb2w7nZnLVBtC548R/r8TR4tlxNBRtyBQQOQjICKrpZ?=
 =?us-ascii?Q?SRUajzWs7Tz6F1wXAiFrturXtod141JQCUB6wna2DbTQ5hHX5h5PyfvfGwTA?=
 =?us-ascii?Q?vwEHDHU8B9vYJUPMbxxmXgQAi49C6WIcX2qmKfklNyUvZkZATI3OwGsjtGgj?=
 =?us-ascii?Q?iwYu1jxK4vAkW0JEoGYuiqnXLuc6+yZvjhlkVVEbQmlMEMy8PU3Ra6ghkzaS?=
 =?us-ascii?Q?sqXYiGpmYgXcqCUHuwFoEhVXuCW9Cd4aifHZfme5h6Ce3O3hYPzPOqzvJH6e?=
 =?us-ascii?Q?GyepGBFa/aN4qY4R2mPaX2gp2/a3YSPJdQyNWgak3evx5CVqJjIiAhXtQk8v?=
 =?us-ascii?Q?3lxYD5SUQLjhrDtJfFp6KFdJP7DmzN5awEHKIPPh0q8/ZtORMKLLEk/7gbT1?=
 =?us-ascii?Q?luI1FQ+NoPLMxKP02xowuEI7cuUL0qfDujuwY1BAyGttWatCCnVztohzSQ27?=
 =?us-ascii?Q?mGoFplBOY7xSEOTacvGKAXJk9+KoK2/Ll/GYiXJPZzG/cHtt+JEh1ACPunGp?=
 =?us-ascii?Q?mXO1beypZkOV06y2d9uJpabt/t69ZtBRiZBemsV3ySHfSpPnrpGLOvU03+L3?=
 =?us-ascii?Q?zwm9sgp4BT2xbXd/GINr3I5jtLDniFD2t09RN1ddpU7+R0eS2PlYoI9UYKeL?=
 =?us-ascii?Q?mVS2IkV4vgfW4n6IHkdPkSUM2Teo0BssxSX4fIjlfU450IPwclfS8EH3bsXX?=
 =?us-ascii?Q?i2untqr6O0qta5Wuabc7kQClsMi85HmnPzae4sCGIbFRxrSwmdo2Mu6zebVP?=
 =?us-ascii?Q?WnYUy1Y6aLvXe0Z8/NrcD8yAFPPJobPETNT1m4EGaa2AhU0OVdxwEJm9SNPN?=
 =?us-ascii?Q?MOk9vajgcSEiQBEbjWmZw3GTbdGArwkGO6clyOv3W09i/0gX3A5fEVu4E/6X?=
 =?us-ascii?Q?FkvpCPKSi1+Tgi6klS1AX9x7N5Dj5Xs=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 ac9aa143-d795-4b14-6da9-08df4f38366c
X-MS-Exchange-CrossTenant-AuthSource: 
 OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 23:18:16.0380
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 
 xf6LzdoKxS7D+zN7cXbb+w+fzIYRzBbkEAG9Sa9cxrrxs8dM4PpUvIAhOzsalEwcUPL6HpNqtPFA7j8B3/lFmxN1uRwxnSh/cGG8OPzG4zd5LrRg/qenMz8agAEZVlht
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10260
Message-ID-Hash: ZD4HVWGONK5PCWHTP3SW36NH7KAXQEEE
X-Message-ID-Hash: ZD4HVWGONK5PCWHTP3SW36NH7KAXQEEE
X-MailFrom: kuninori.morimoto.gx@renesas.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZD4HVWGONK5PCWHTP3SW36NH7KAXQEEE/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


Hi Srinivas

> The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
> sense feedback for speaker protection, which works out to 18 codec DAIs
> on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
> DAIs). The current 12-entry default ch_maps reject the link up front.
> 
> Grow the three default tables and the cap from 12 to 18.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---

Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Thank you for your help !!

Best regards
---
Kuninori Morimoto
