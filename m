Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0960606A324
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=eg+UvNET;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=e0+kO0Tn
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 485F36020A;
	Wed, 16 Dec 2026 18:01:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 485F36020A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440524;
	bh=uVqHV6/XrzwxVPj8qK++70x7Fouego58wGu7gb92ZuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=eg+UvNETk100cGLDjasixOCM9PdwKrnRQNlP5bgv2JhABTnjpkvowYNOOMCaBBeEW
	 WNLYartIIXoudyGjpOfJ7lLaJc0Ms6HrMeEoQdWa53/oatTSBbAHwYPpReSLxMHtjK
	 dSCA6mUc2v7Cysfa6DvHX6OsrJ9ITnOqlZRMyO88=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AAA03F806DE; Wed, 16 Dec 2026 18:01:21 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D3FA3F806DD;
	Wed, 16 Dec 2026 18:01:20 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EC983F804D6; Thu, 10 Dec 2026 10:58:18 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.25
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796896694;
	b=V26/m3fYGWIFn6ilUDQ7qytA++7Imphz0IOJFCf0ZY9+D2KetMEqxdkRdXwRjYf3qiuW
	 tBeaJH9sxl7CPF3LKVIanf+oUL/3bVUkS00eHEv0Dg6eendkxfVhiKJrLof7IHERc9kF/
	 uQ1XhPBfcDXl+UHKgR5eXEBP0YycvpK8H+v5S2/gdn/elxW/SLbHldLxvb4vPJdZP6Ycj
	 vFvSJwahxnJ50rQcmIX7JHjPQ4+S7P9/AZtnsHf1kG4hCVu9EF8P+uImHppEcLRnJjI+b
	 gZ1W4ZFtXvXfu6Ksw71d2Ir9A/EUTZYRd1nCRXFhNDTmqEbNCjZTq/M8RTtCgxL/x3Q==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796896694;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=uVqHV6/XrzwxVPj8qK++70x7Fouego58wGu7gb92ZuU=;
	b=Nx+btich2hBcVcnWFjyltCobi2N7lvpD/LdxocEPZYX8wZxTmao6EwO1Y5crOM/6xISz
	 WOnwZpcXYySoNrN8ugt7/RfPNmm3Pkd+g6rQRgJeES4Z9k1usQcnQLLpLnPuFv0XnXfXr
	 w1JF5ZP2A+aaRVVW1hng78EoXOszjTIlFB0RFUUF4AwWEycM42FcFhYMZ/APy1O77+wSj
	 j+6SsR9ZU1uyKH6jEz1kJednSZfip0LDmM+8Yx8Ew+jNCZJiX6m08fYQq8P6dQ7Hs0O/z
	 YDXZYKYkq3gUlZCkQKVbQgEL4wiyNnN/N2fuQ5vwSmbmOKPYtHCqlMyCcwpxhGwCNKA==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256
 header.s=selector1 header.b=e0+kO0Tn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.25
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azolkn19010025.outbound.protection.outlook.com [52.103.23.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 88AFCF8025F
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 10:58:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 88AFCF8025F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256
 header.s=selector1 header.b=e0+kO0Tn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cL/DnEr0CN1FeurQX65uZ8v5RpO+qOTRxtNUcffvsn0BKXBOUAVnPaXWt2Q7OSnuSeV+hENw7zQVf0vtsOHBPsvo0/QSe5kiNU9N2yOIyKULB2cVBDFd3+ZqS69Fm2GHTwggSDHQOthMuLp+51a54VK6eQndED7LNoWjzfDrsMEx7BQXsC7nBuv0W96Rv/uu/Dg1P97RFgYCHdw+GfnuaHvJyaD2g2OYSSWHmkQCDesbeein1HGOZYkVxZWLhNlBPAMw2eG/J1QjFPN4bOvc9lemxNaoxsEDmwkDJHQKI6AzUP0BPdONK7TNc5XIiSvHoHTZXDpiGRbGvDV1gvXMnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uVqHV6/XrzwxVPj8qK++70x7Fouego58wGu7gb92ZuU=;
 b=uzR2Eh0E9gXg4iYAAbfssRKlpEBcC9TzQj4mu1+K1MHLmFX5K8FvxfbYnjiSYoMFiRsYFXNowRMIDHZW4p2RVYytjkMQnUo0Mvj/50dpZrIB+8sfuIntSrKiFSKPRlY73Pnzr1ic5ljJjhWowNJJ3dIGsaHxAPLCgApmlKnNHcsRhvUpPyp0zbYyax5IXLDOfAfPEYDDjjVtXsgxIfomT8WN2ShdAVpBPyVg/sKHiGiJcmjJUYtr/Hatv4Jyhv6gjs9nlSjzYno7FG1jQfDNYyxVj3+rX8HBnfPNXqeVNfOVTkRnDWVDgNwG8phnQGOTiDTLNFtpvJc1yeYGugipzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uVqHV6/XrzwxVPj8qK++70x7Fouego58wGu7gb92ZuU=;
 b=e0+kO0TnF4CcqrnYW/xuoXOa9kHClYmH1NrhOccNfL+Ox2l1NJLoFNsX2jSkFz9n/EBY81u/VB7zrkV7vpax0NXcZWhjpyOBtjF/tjVsLwB+1S/mz4qd7M77ofFpCnLJWPmMvwPZn+dbScFL9PsnXGiPuXEih+cpm07Yhk26Cn64iKipePS6oVA1Y98uwW1VRJuFy6WNXTlM1VLE9dow1mACmUOPGutteHDjMXgR3HNwlFJZTT25AWrvV+w39MtaSF7TF5em1hlDTfRUcEBL1zsKcf2LKzWxmghts7DqMO1ZtgDWFBFejPbxnLMuzsJWSn4RKsovcKjfQlnt55i2ZA==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by CH4PR19MB238014.namprd19.prod.outlook.com (2603:10b6:610:522::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 09:58:09 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 09:58:08 +0000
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
	marco_giunta@outlook.it,
	perex@perex.cz,
	robh@kernel.org,
	tiwai@suse.com
Subject: Re: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic AW88461
 speaker amplifier driver
Date: Thu, 10 Dec 2026 10:57:56 +0100
Message-ID: 
 <SN6PR19MB2303BE70EF56956DF8D4BC70FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179688834419.884897.12892276800127849329@mail.ustc.edu.cn>
References: <179688834419.884897.12892276800127849329@mail.ustc.edu.cn>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1PEPF00000D5E.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::493) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID: 
 <20261210095756.12257-1-marco_giunta@outlook.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|CH4PR19MB238014:EE_
X-MS-Office365-Filtering-Correlation-Id: 44bb2d88-ec67-4701-118f-08df56a41758
X-Microsoft-Antispam: 
	BCL:0;ARA:14566002|5072599009|8060799015|19110799012|23021999003|260925184616899003|15080799012|24021099003|55001999006|25010399006|51005399006|3412199025|440099028|12091999003|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info: 
	=?us-ascii?Q?vQSVuSwACHhM9EHlSBEPHXHbpea/QEzSLZoK+nCkynpSx+4K3UU0VtkZ8aV1?=
 =?us-ascii?Q?717pEbBpH/V4IEZBOzyJn0bQ0Ky6C5c76ZE0Z1ByFOrBQ5fbA9MkVCiwCm28?=
 =?us-ascii?Q?OqXbQasAfLtb/D6cuoN75bopSXq0AkQsfSCNh+/+y/9gg5PmkgcU3ljgoYs6?=
 =?us-ascii?Q?pCehHxKV8R9TfbSrQre7+IWhcobd2n7bO+rowsDKuj38NNTnLLg7GAnkmiLH?=
 =?us-ascii?Q?L41CTGHFOhWvWkCtpsK/kQk8RTUHsQ/qM4rZNGi3i976QigavjT2zlti5mzq?=
 =?us-ascii?Q?T6RBDcyLXTT7ZC7TPENv5Eg/XwYU/1unUH+su8MoC0nuFeSZYm4wNiCyscxh?=
 =?us-ascii?Q?AqqizjvBaSw/OG0KOOaJE0p1uFCIvngZENFyOuh7Ak1QYwYmWZlviIk52Eyn?=
 =?us-ascii?Q?ZYTXE0SRWc+wECJTHDL3T0npSgw7y0++GpuFTcfUkNDmbWyFOg9iy6WCdpRS?=
 =?us-ascii?Q?HNv+ZwYnrZ5cp4IaqyYkzxJsprS5RE95e5BXQRkjsKksSL0w7PkFNv8/Gj7C?=
 =?us-ascii?Q?cHvHANvocUE/23gsQgbO0JEZj50Ri9zDxJNS47UP0ogTfeNX9f7VdZEhO7cq?=
 =?us-ascii?Q?tZJN++pMpf6Nq+ouGmd8umNaSLff34asGQnYP26TymV+SMwkeFgwP9+DSKgS?=
 =?us-ascii?Q?q7KSxAUfaPubEFfX/uX6K1o5D8B6e7lFxWiN4hdZ6SSflBoahDUWjxtcs3pL?=
 =?us-ascii?Q?IkIjSfCzy2ibHWG8LL4z+LEFS/A9bEJSiYC+AKBuPHQRqKS3BhtQ375FVOgt?=
 =?us-ascii?Q?EHw8euAKL2KY5f359RJ9WsEMr6+S9I4JPxndaJoqM3zjWZxAHOYF4Mkp8/Mh?=
 =?us-ascii?Q?O+pKO+jBk4fIzJAKmQ7RDi8ZmoMuRWeLFCnX74XmsDxPj8E9fjLMDUB6sWOX?=
 =?us-ascii?Q?2aIHMMxertcrPqdf4+2laCRzMS+q9qys7D317cVueWuOAbLlkT6FI9HSMoFg?=
 =?us-ascii?Q?1sKCamsU3t6wQ8+bhtMLbRQJxC9seUKuADG8PBSnfj15A0m9OP9q98Me5Skb?=
 =?us-ascii?Q?dgK9pKAKa3T5LeX8no+Q8zUDpw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	=?us-ascii?Q?XMafdh2I9aFagIKBuUIe3DyNlPhWBdtPspwnel3xsOkRj2IILj6NeXbGu8/t?=
 =?us-ascii?Q?ZF2mAjqXDPWvZg1G0FZDD24BxVHpWbsh7ik2+CcP9yZQR4h5ljoMT68Y2mfr?=
 =?us-ascii?Q?E+1R9Td9iUDUNiRCDTi40JnShLvD+MLK8E7L408rMAa8e1C63qLDJlxDZsEn?=
 =?us-ascii?Q?NWShOfs0FNSt6Mivywi9Shl2NejVSYHzD4sPPN3GxbZQesieYrSrbzS+YDFh?=
 =?us-ascii?Q?DL+ATdkzD61/t5JKNzmSSAggjb57y+j9JDhBugSGgtYwXmJ55iYXJlVqQg0O?=
 =?us-ascii?Q?nXFzI7qgFe8ivTOe2OpYUezibX35uob0NQ/svVJ2g6cekJUiMOb7TIs1pViC?=
 =?us-ascii?Q?0SCYR33z1OsDpl+TYbvy0Peu7QkppblexCJxisFrQc3HneevNrfnl9tebLqB?=
 =?us-ascii?Q?+uSfVTFUBB90Bhuj//GUQTq4XVZKW7MhDVdlJYdA9w5XBYOS2SNR2WIou9fJ?=
 =?us-ascii?Q?j0yw//+a1lg3pnqU+tkGqKdfhPkYBBFX7FXyHnmzIDFX0l7IT1TP81GCkj4C?=
 =?us-ascii?Q?pCYfOa7QtaCldKXw5YhIjG0XSHM1lfIdOM0fEKpAGWVMXPm/qQG140Ed5Pbt?=
 =?us-ascii?Q?5z0WRZbQtz1Q9n3KrW1lE2X448BB10/ZOCdvSXpkSrEbVUMmMQY5NEmgl2Lt?=
 =?us-ascii?Q?ldkagTuaARaIBX5WpD0/wWQ+hnIlO2lspxo9pcmIrb9kimbb75tN2KeH/jTG?=
 =?us-ascii?Q?NtKokPiAS77POPko4htavxaBAy2hc3OYTqbfVi6OXpoMRyRLyLrJO7CVvAOn?=
 =?us-ascii?Q?wQcGBlGCu2LD+Bj+w4AJZ7cEbmY9kYZw0l9zuy/myZRwFwH7VqBkgHQG3eLe?=
 =?us-ascii?Q?FfFoFKhiGfQ+aJ7wajZ+lbp6GJm0isBUG+JYRryudVR8ULk9Cui9SU0JME71?=
 =?us-ascii?Q?GlcNIP1mFeVNooiAVF4rsiso7PzytQHIWO5zLOQz68KsEppaAQGwlkn4559u?=
 =?us-ascii?Q?k8gZg/+vXPIRGdk/xLRpn6w1hY5DAIkzKFzcSblzDnxvfA+7b2+k2/TawzMo?=
 =?us-ascii?Q?5Bx8Rn2d/20Z/3yAeyYIco3iHTAeuh3kI53QH/qzlcksdrOxj1FEzoV9D3A6?=
 =?us-ascii?Q?RQjErXguE9AqRSw+ng3ISbnSNPhI74HtpoJDSjVSM7s0WZUzwqTudDDhAG4B?=
 =?us-ascii?Q?as+16eoDxWqCFmH2PsJc/zm9vyZege5eDpWeE5E7+wNVnigmw70/X/qj0SLR?=
 =?us-ascii?Q?mikkCNi52uqmzl2qfG93KdYwpVLzwlA+8Ap9FUlwLlHvOKA+SsDkxd3Ew520?=
 =?us-ascii?Q?FTCgrTJcu8KWrxLm8+hktNVwLB4HyPAxDvw+wqlNzsVEqF4FxnrRZCs8Q3Qy?=
 =?us-ascii?Q?42jkxscooA/XC3oRZBMidVxqGHmkKfAuxHGDIKo5ipSmXfQ/WBXTkYz+RDCg?=
 =?us-ascii?Q?vERBfg2O/2wtRfQ78PCkcbId0sC/?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 44bb2d88-ec67-4701-118f-08df56a41758
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:58:08.8463
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR19MB238014
X-MailFrom: marco_giunta@outlook.it
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: U3LVE5FTHUTJJSSAA44FOQJ2MZFD35NL
X-Message-ID-Hash: U3LVE5FTHUTJJSSAA44FOQJ2MZFD35NL
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:01:09 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QUO2HC2A5FL7C3MNSW3WG63WZIYORDKQ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi Qianhui, good to know we agree. A few remarks.

1. You mentioned using devm_regulator_get_enable_optional() for dvdd.
Use devm_regulator_get_enable() instead, as aw88261 does. DVDD is always
present on this chip; the optional variant is for boards where it may be
absent.

2. If you make reset-gpios optional in the binding, switch to
devm_gpiod_get_optional() for amp->reset for consistency, similarly to
aw88399. Then you can e.g. skip the reset toggle and its sleep delays when
the reset GPIO is absent, as aw88399 does.

3. Finally, another comment about AI usage. I'm not an anti-AI person:
it's a useful tool and I use it myself. But you clearly replied to me
by copy-pasting your agent's output: I can't help but notice my *exact*
wording parroted back, and the classic LLM "you're right" multiple times.
Your replies read like a chatbot validating its user, not an actual human
engaging with a review.
Please don't treat me like Sashiko. Unlike the bot, I spent hours of my
free time on this review: I cross-compared multiple datasheets,
upstream and downstream drivers, and went through the commit history
and LKML for relevant precedents.
You already admitted there is no source for the register whitelist,
which means it was invented, i.e. AI hallucination that went unreviewed;
and the I2SEN/I2SSR mix-up could have been caught by reading the
datasheet, which any recent model can parse from the PDF. So I'm
wondering exactly how you used AI, and more importantly how you, in
your own words, "reviewed every line and checked every claim".
I'm also surprised by the approach itself: I would have expected you to
use AI to port the upstream aw88261 driver (with aw882xx as a reference)
rather than to write a new driver from scratch. This isn't wrong per se;
it simply means that now there are several things to fix that could have
been correct from the start.
Of course you don't owe me (or anyone else in the kernel community)
anything, but the converse is also true: if future replies read like
this one, I won't spend more time reviewing your patches.
If I'm wrong in any part of the above assessment, of course feel free to
correct me. Please know that this isn't meant as a personal attack or as
a way to diminish your efforts, just an attempt at an honest conversation.

Best regards,
Marco
