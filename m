Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18328606A332
	for <alsa-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=kcpHkD3U;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ti/hpu0j
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E9F1A601F4;
	Fri, 18 Dec 2026 10:13:26 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E9F1A601F4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797585217;
	bh=lsjOE7M6DfI9cPREhqaz4OcaREzfI+dfz1Wp5tal0jI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=kcpHkD3U2R2vYkKfoF4vJ4deQmVvA/cRWHVZLhwhddcpQ/ZK6W9qDzjCLoTva80sc
	 fEpOTshmV4kwpxbGYQ1H8pNl4UJWNxqz7lzkejqEF+/K2EGxkaJIExiMJAGDfgZvWJ
	 frP6H0raoqli9IbxLmd/ZREYZvgtFBdh/9GO3nG4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7507DF80603; Fri, 18 Dec 2026 10:13:03 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1623EF80620;
	Fri, 18 Dec 2026 10:13:03 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 21572F80538; Fri, 18 Dec 2026 10:12:57 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.34
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797585173;
	b=Ess2FVYkfuckVUZdJlvkRq5k5rKBAL0J97PWiwWN5ynPb7oLgnSOUlq/0zY60ZO1SFPr
	 vvmzhf8Y77WXbvntUHV7rE5/dbab95nmQn+lsSLu4/zATC+3wM6LuMg0XTK755t96+P8B
	 9rxBAIqIdT9zAuyjITLQijcVQxvD4dl4TolbPI4s28Z4HHxyyDSeyMiNb/TZHtqkZQW6S
	 iL+eaPo508ypFLLDsxcw9CAME9LZ5UPYskL2zKonfBmIMhlG8m1e3MrGkb/pgDTifNOss
	 FVQE4OM++TEboKPJLiAPl0QOXioFrLb5uwXYvQiq63Bjisn0eGOm2RnC/JFTvmit5Ng==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797585173;
	h=DKIM-Signature:Message-ID:Date:Subject:To:From:MIME-Version;
	bh=lsjOE7M6DfI9cPREhqaz4OcaREzfI+dfz1Wp5tal0jI=;
	b=rQkTdN6DrfsEqT6Lf28oq8/Mxc3YOHQnNQaEy5ljRY9bFJ1JLxEQ0nHq1N8KLo67qB7g
	 KwN5k/metOVKPRMuAjXlwD8wWfVj785T7J15zgB3lithteTNtTEClKP38l+2d0QDQwweB
	 /BrwBfY44iLWcxZxgUIo0yaIOc0cZckjJBnQfBy2GEpu0ZehqvclNJer5SHp8wa9w1Rax
	 EKpte5XnogHHfdrfVUZ9ssUA8kQqvPz2Cm2ack1QRaRyklDtfrWTKT5RkoalzrW8Z/W8r
	 e8HQFQrHJIjOTcuxHMDixhhj0GrnCsz0VZ2d/cXfWGR/qhRYkbYVUFeFZnL900z4JNA==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b="Ti/hpu0j";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.34
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010034.outbound.protection.outlook.com [52.101.46.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D6DB1F80073;
	Fri, 18 Dec 2026 10:12:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D6DB1F80073
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=Ti/hpu0j
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uu1lrKqeUNSnXSSrP+oZpZq5b7rbLEd/St3QzifI14VmJn6p59Ygr9llYCyXxGsUBKABlUG4ariBsOXfF1Sof5SQjMXUVJindPiOzLoW3LkXbc+OxZnAuC0laKIt7DaE8TRT31sEqNNPzEFJ/BNueVyas8LmpHGQSr8bQ8A6l0oBuWEUUJskCVmZAWw6APLgc7WdmKw8gbMXoD7HZx3qI9cDmV60RFsrwK/YkrKrcBIvY81ovPOPH6KzHLfJ85JvOX11Cb7m/YbfZgBioGtdNNRKTGf8W4AE4sURFkZjP4aCgP/Ose534hqHldL2paLBhsyiDMRc4hFrYWpxZv4TRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8nhZHguILdJWF7C+91YeP5JM+dYyz4WtaOHfKUMjuKY=;
 b=hwJLqSZ94QTow7WDULPy0TRiFqzZTNHMRw4IHPN+i0WaJOSPr0Zh2bdoSx7SgOO8xBJb2T3ECswbJQRtOhDee+qYT1XG8GwS2dNMqmFSbpE4J6JOwTW8KuadZJzVpYi3OdkGIQnrI7XP9v9aYpsUTbBeZNzPN01/no7wGipvmjDJXAnucEGabm1l/zsVBz87RtBhqOaiG8/fksQoKnrRGHbYOb/6zrwcxvaSyI4Eu9rom/PM1hGRIhlihB3cwIC2DnKUj8qZ58xsaYJJ9RIOxdKpFGff9WmU/9umt1SleY+YkvOHxnJhqtJFyuvuZnHNiZMSIb35OSlPxEuc9dUU0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8nhZHguILdJWF7C+91YeP5JM+dYyz4WtaOHfKUMjuKY=;
 b=Ti/hpu0jCnus+xx8bNdOay9kD0dwRWcR99ootMRPXG+8+Be9HSz4cjWTFhoulO/ABPhLDazoQs/MrXgm7YKog57o/WM24J8/xFWJXr996nhYlWkhJoedwG+hRjXlbhYNIFvE8PnIH3sy9BwtbVsxn/KJCxzVTsZqWqnRFKfCskM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SA3PR12MB368938.namprd12.prod.outlook.com (2603:10b6:806:531::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 09:12:45 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 09:12:44 +0000
Message-ID: <16873da1-b83d-41a1-b7da-5d1602142b88@amd.com>
Date: Fri, 18 Dec 2026 14:41:09 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] ASoC: amd: add RT721 SoundWire support
To: sravisar@amd.com, broonie@kernel.org
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, yung-chuan.liao@linux.intel.com,
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Richard.Gong@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org
References: <20261218083903.776845-1-sravisar@amd.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <20261218083903.776845-1-sravisar@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0294.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:221::18) To CY5PR12MB6252.namprd12.prod.outlook.com
 (2603:10b6:930:20::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SA3PR12MB368938:EE_
X-MS-Office365-Filtering-Correlation-Id: 8997203f-b9d9-4c68-61a3-08df5ce71389
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|56012099006|11063799006|18002099003|22082099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 
	hOOgblPm8AVaaRaveMYQiD6xwrRmRyYLPL1WfFXZP8+FS5bPB7vMehjyZoGUq4YK7IN6F+7DWmrFAaj0xg/7DdecUAUOjQSJCslOYH/6MQdyN1slhCio0GwdpUlXYj95Vv0yH00MYleNU/VNNnr1dXNrcUvkMMGu/lBkan5Erk95xZ27sII1R63tVOOYiadNuOm12ibZDg+tfUydWZ2HcZDgRgRHQz/czYIxD+yZWi+NKibwrlD5Hj02RjYJ/b1Zpohj2OzgrjSM6Ya4t9nhARNZlymPMOHVUMmWPkAjBLzwui5hLQa5zDh2ktdPZh9VM63ZGkhyRaYRucaY8MAbEe3Qq2LI5zvC5CuwMdkPSNbaetS9+3Z9R8C/7VqPVGvvAgyPxL1Q339wxjGYE5bRg7/JyxGynQbdJ44w+QTZoXt6mKM4cBCvDVqSNu+LXT7IXIQBgpGeUf5ppX+fU9JyM1RwGK6w6oUy93qOpmNVw3m6wXDD+Ney9BBGuCvBSxNnJLH+BWuQ25Ze/5XMwcILhtbYoqdE92vgcnGjbc9xDu3ckmMlateY8wS2E7+bJUoZhWSHn1at577R7nnzYZwrXLMOqAmhlZYCLoX/H1tnr7j8ubhZw0JaUJtZVQZSQ7Ajw4qW+txv0RxdNjiGQIY81TSJKFokRysiyKXFx+okJ70=
X-Forefront-Antispam-Report: 
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(56012099006)(11063799006)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	=?utf-8?B?OVF2ejdrVlkxdDIrRmJ5VUcxR0V2L3JLbWt6V2Q3OHdSYXNwZjFKRjFJMjla?=
 =?utf-8?B?OEZYN2lGVkpWNlNOZzZzWCtFV3IwcmdJai9ab2xrZW9GRFJKTjNncFkvYjNs?=
 =?utf-8?B?dS9ObTZvRFdvRHZGM1JKUk5YZi9BY3BqcGdRNXZFbnU4ZDdsT1lIS3JTaHM5?=
 =?utf-8?B?ZEc3MnVwUzU4MTBSdWNoaC9tYm5yT3pKb3BaV1E3dnRKVnJQSjNEZGFpd3Fy?=
 =?utf-8?B?V3hOeXFKR09kZndWRUJnUVpqRUFFN2xZRDkxRU9Lak91YWtJRkFPcTZ2MEdM?=
 =?utf-8?B?YllqMCtKWHFhaytqT3ZMbWIxOUwrZE5va1JIRUJuLzd0bkhMVVZiMGxQak1a?=
 =?utf-8?B?OHQwa1E0NkZNTEN0YU0yZ09WU3ZySEtTVWpzcGhNcEVBT1B6bExuN3hQQ2lu?=
 =?utf-8?B?UFFTQ3F4eHE2ZFpTd1UvQlc1TGhwakE4ajF0NTFlZGN0VlNkbXdvUmJUT3VF?=
 =?utf-8?B?TW15b1ZBa09HUlJNWDgwNWZLV2VwdTRZZTE0eDJnbjZtcGkxWWZFVVpiMGw2?=
 =?utf-8?B?VTBBU1BxbHBEa28zcVNyUWNRSFM0dUJHSlFIbVFpR0Fid3ZvdDJ1UWdwN0R0?=
 =?utf-8?B?anJoQU1SZjdaUFBTTnFLTWFqMnRkS1AyWkxOVU9iWS9xbWZkd29SZ0hQU1Zs?=
 =?utf-8?B?aW9DRGVLMERVSTYxQUNyY1NNdFVINjhiQjV3RzFjQTFpYVVmWTFSS3k0RXZG?=
 =?utf-8?B?MVVPbnF2aUFzSE9TdUZlTFJUZUczMURLVGh2NEJjeFFkOHVoZmRrOHdta2Er?=
 =?utf-8?B?YUlBQW5yaHZaVWI1VEFqdDhUWmNnYWdYSlFJSWFYMHBYSm84bGJtU0dkb3NU?=
 =?utf-8?B?dWVFZ0NhWjFOK2xPSXl4cmtUZzNLUEVnR1lvOTBUN0NUWWU1a1VmUjYzcUpB?=
 =?utf-8?B?TUtscE8rRnBwR0p0QncvM0d2RTRraVNMeVg3ZUtsc3N3bVBZY1dSbU1aUVor?=
 =?utf-8?B?MzViMmdCaEFQSXlyNnJqU3UrWHE3QTFZSzFtNzB6NmRrUDVZaXErdXlBMXpz?=
 =?utf-8?B?YS9YRmEzKzlvcVJvYTRNdG4wYjRWOG5IMmhqYkVrS0REWnExejZYdnozUnZ5?=
 =?utf-8?B?d0ZUOGVYQjN5M015eVNRZEhFMGxMeEdrNitGRW5IZDJCUnBmWDlMMXVPY1c4?=
 =?utf-8?B?b2FCQ0RpcWhvWkJ5VXpBVGwraXA2emFLbTRDa1RHeE81OXc2elM0dHhoMUpH?=
 =?utf-8?B?WmRtejdwQ09OTHYyVmdaNlJuWFhIbW54ZklBWjBhSDNoY01meTJ0NFFWZWJm?=
 =?utf-8?B?bldNaEpQTDBQbTVpSVk5cjRvWm5xcm5UT3JPaDRxNXR1b0NSR0xNdlV4RVRE?=
 =?utf-8?B?ZHd6SlAvblluN3QyckNoWXpTZVd5RHdGalF0S0V5aEJUSFRKSiswRW9NMWRX?=
 =?utf-8?B?ci84dFExbjNyMTUwNEhVRUxHaVJSY3JGZndyYXc2RUNPSlljajNIUCtEalN2?=
 =?utf-8?B?TXpSc3lDenI3VTFEVjk1UjdCZDdDcWd3Q1JnYTJJRnZRb1pLcTVNc0Z6cHFI?=
 =?utf-8?B?dDBNVE9scFI0aU54QTl0c0Rjc040L09sY2k4NDlwZmpyMTAvTkFRUTZ6VXhK?=
 =?utf-8?B?Z0V3K04ySytYbUpoTW5RLyt1Z1JBQ09vVkxhMEhXekF2blkwR29LL3ZER2c2?=
 =?utf-8?B?MEZPeHBnbCtnREpuaExMeWtPYzZIOGpUUkVvZHhPRi9udU5tZnQxOUs0UkJZ?=
 =?utf-8?B?QmZpQUM0L2djTWc1c0FSNmdhckw3QTZiZ0UxQmk4VEVVemUzd04rZzNYaXZs?=
 =?utf-8?B?S2twaXV3WVRSaUxFRTVva3dEMUdLRjU5bG5LaGV0cDJTWG11M2JacWYveDlP?=
 =?utf-8?B?T1NGbFpLK1ZmNGZ5Q2JzcU4yTGpqUDN6VVdud1BobUxlNkxqYmM4MmxCNWVa?=
 =?utf-8?B?eGdjMjdOV0VXejV2QUlEMU11T2g5RmFmYkVORHoxeXIxU0tubTNhbU5BTU5t?=
 =?utf-8?B?b2Q0VUp2aFViUlorVWJ4d1k5VzAwdjJsb1JIZ2JtMDFUZHFzdTlpR0ZPdFpx?=
 =?utf-8?B?R1FEU2krVHkxZDl3MnJKRUN5emVDaVFuVzhqN0dEbEtIa3Irb1QrbmxxaVNR?=
 =?utf-8?B?Z1Y4RitxMExUSHJOa2VJdy9jbGVsSGJXYnd2aEZ6cy9zWDJIVU05M3Y1bmZP?=
 =?utf-8?B?dWNYSGNzaWRPZEFGLyswWlJxYW1zRWVTQ1VteWRRMC8waXQrTjlWZ2ZxZW9C?=
 =?utf-8?B?RDRubEhSN3lTNjcwV0RSSjd0N3lkT096UFQ5RFJ1a1prLzZzU2JCWGV6MWVQ?=
 =?utf-8?B?bDdIQ3ljSlFxMEZKbkhOY0xpeGppRFhzN01lbnBmUHlCdFc1YzAxeXFybVNK?=
 =?utf-8?B?MTNxbHZMVklWY2hsOEoyclhzWUMvYWtuN3VnL3FaMEd0SCsxb2NuQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 8997203f-b9d9-4c68-61a3-08df5ce71389
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:12:44.8108
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 
 1BAfxNAQuFe14+94E5jE2LpdkRKO3z85guaHcuylmmh7X1FzYp5HJQvOZAHfS/xydGVniMolQknybVI6qj1jPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB368938
Message-ID-Hash: LYDHFLWWRFXZFALETJ5BGIIMWRWG5U7N
X-Message-ID-Hash: LYDHFLWWRFXZFALETJ5BGIIMWRWG5U7N
X-MailFrom: Vijendar.Mukunda@amd.com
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LYDHFLWWRFXZFALETJ5BGIIMWRWG5U7N/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>



On 12/18/26 14:08, sravisar@amd.com wrote:
> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
>
> This series adds RT721 SDCA codec support for AMD ACP SoundWire
> machine drivers.
>
> Patch 1 adds an ACP6.3 machine entry for platforms with a single RT721
> codec on SoundWire link 0.
> Patch 2 selects the RT721 codec driver for the SOF SoundWire machine.
Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Changes since v1:
> - Patch 1: select the RT721 codec driver for the legacy SoundWire
>    machine driver so it is built.
> - Add patch 2 to select the RT721 codec driver for the SOF SoundWire
>    machine driver.
>
> Siva Subramanian Ravi Saravanan (2):
>    ASoC: amd: acp63: add RT721 SoundWire machine
>    ASoC: amd: acp: select RT721 SDCA codec for SOF SoundWire machine
>
>   sound/soc/amd/acp/Kconfig                |  2 ++
>   sound/soc/amd/acp/amd-acp63-acpi-match.c | 44 ++++++++++++++++++++++++
>   2 files changed, 46 insertions(+)
>

