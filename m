Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD07606A31D
	for <alsa-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=QKA05bJX;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mVRtCfkh
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id EFF88601AB;
	Tue,  8 Dec 2026 04:58:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz EFF88601AB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796702338;
	bh=2k5Xf/gbtMh5xI7g6ch+1IDrcdcFspoltzlv57mWjKg=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=QKA05bJXyu6AYQL8LLcraCDPIg+RYH4I6i6tSaBAxfpM/MFGm2RgJNUzoc19gmKbF
	 WhXj5nZ65EplQXBQ+HVOfVX49aCs7VHT69qwZI0Gpshmv8k37Z2nkcfRvIe6KljeRE
	 p9Wt5AHjdCq64AEyDjSOKsCWQqG8NYFgbYsMrDWE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2F5EFF80600; Tue,  8 Dec 2026 04:58:36 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 601E1F805FF;
	Tue,  8 Dec 2026 04:58:35 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 130ACF80538; Tue,  8 Dec 2026 04:58:17 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796702283;
	b=ja8bGCIw/vfBMF52WYQzmvJroxXmJL6BUt+iqsgHOUZ8D4/efNSeJbIzwzdSgrYyy+rF
	 B59VurVeHL7OmvoxLYH+8h7Qw5mmofXgjbi4sCuvumzxICUQEnTrZ8HQmB2z6NA1BnGsk
	 Xrwdx0t/VfzqxOecp2v0KN5w3wNGAsXbwijTfVZVRiPp7t22UPH1/PjKxvgGsdLHSHfqA
	 RZlk+YHiP4wHfE4uZnPzFzx8ha9zHhx5xgLE1q7gjV2kyvSIZDbI9SAUrNnNZSSPyCGd9
	 4t/x1z0fH85ueCmEikda3BFE7IBT1PmXDd/b+/7h0cvYvyvnhaOR3ehzgXSetchttwg==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796702283;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=2k5Xf/gbtMh5xI7g6ch+1IDrcdcFspoltzlv57mWjKg=;
	b=Y4srVs85qeeyyLDx67NHrlMOG8bOlRXpKjJ3pzXlUx1BRsBNZrBusT7H5QwP61oiIZ97
	 Vj+vjagpbkTHY/WbqXBeDXyGw05FS/HODSPf9OCK3sJW7vQSNvPki4p0AS0nUmqEOQIzQ
	 SMsuFo35KT+pId6ao9slNsK3houwbpvmyGk8TMInXdZZiXFIGdNcLey8r+Jswwx931KnO
	 Ms+G1Fm7WHTXveRtQdJbbGct+g+8mv1/D7+6oWcN6MnmlsJJxtz0whbshwbNnFA3kkGbs
	 M+wvYfL9sqrMITiW5Q2T6pA86PHEIYmJa2LAhpDjjf9VmRceoGrAYhiLD62pa4tyVRg==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=mVRtCfkh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 60443F8026D;
	Tue,  8 Dec 2026 04:57:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 60443F8026D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=mVRtCfkh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796702282; x=1828238282;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=2k5Xf/gbtMh5xI7g6ch+1IDrcdcFspoltzlv57mWjKg=;
  b=mVRtCfkhnr4LYegv10Clo/Wp4p458ALUyDcSWr9smyyHijgB4Vs0U2kO
   9tQygj0HN0MJkFkNza6bxfUM/JwW5v7wtbufPLwlJuwfG1tPjYoGOs+iN
   vNRvlBKoF/Mc1C7xKfljkxpdEgxKdIwJ2anXyt24ro+rUdb9uYHrtXzGa
   8pz7T9NSwQ6YWasroOQD0eGjXtd1ehx4rkjriNmlIX/dYVTGSTyUJqRv7
   KSjljW2MZVLN7zyrMMj5yShqPaSuBwiMRKqD37M26e1mc0ISrBmEJL7fZ
   aqLKxZYMadrgEo/QgPD975fhp6plPJvdFhsK3qbiUWdUdm5c00SzYLUTi
   A==;
X-CSE-ConnectionGUID: U0DBWxrjQ/a5+FBI4PGc9A==
X-CSE-MsgGUID: 81SS3LnHTWi8OmBO7xn9lg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="389966"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400";
   d="scan'208";a="389966"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 19:57:54 -0800
X-CSE-ConnectionGUID: cFYCOdcvTsCuaGLN5ONllg==
X-CSE-MsgGUID: ur83BrZ0S/C0NbGOlMnImA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400";
   d="scan'208";a="14660747"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 19:57:55 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 19:57:54 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 19:57:54 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.35) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 19:57:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LmjHCMWY4Shfy1q62H9ehCzDkNH2PXMyhZHU/cJefXA6z1HVzBMrac67u8ZUfA/SS+12KlJBRtYthqizbwXVwRDRk7GPoG0wbsZhQHrNFIbWAq7tWpX+jtRpBnHnXW7S89jOlEjRQpe/5cKTU15ICiBv9XrkePgCklKGi/MSgAwG6uf0crGdZwfbCSRjY09Z2E2TINsB7UskPiqB3G5SMDxFwLFGs/8bm8n6KTOEaSYG4n12u6/Rzh0HdbujyOoEZ03dWYB2Eq5ovmYjvdCMM110Hav+I7SNItGOzskS2P5JMISYm93uZQR6YefzOlRzONfDBKTIgwHVDHVse4vE2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2k5Xf/gbtMh5xI7g6ch+1IDrcdcFspoltzlv57mWjKg=;
 b=kAl9QdVA4evOiLyIlHHg+wEy+qeb5awtYOeVYqCUgfaa24XsNgoSlPsZJo7M8c5bOpSoKotdAtw/c7/PqpuP8mnEfWqqhjGQc2slNxGkaY36WXWcW3x1CFOX05+67hPrI4xFARK7ZKdAoKEaKEEGtPbuJ8tjIb8SRHDTaTFmH/wP1hOVrsZCbh3TABIk8Jmgb3vhD6ORpK1ihpmZm1QVlQkpmcbwL1FjSsEka5uUl0q3DTpnPZpXO6cKpXpPY9pM9i5vEXAnMQEJ5w5TmXP5JSONBmCa6ZCd96fWNWPLWuDc+H07WawykaVYPfsxzPymm5NFQD/l9yb4ZVPrf7mfHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by DS0PR11MB7310.namprd11.prod.outlook.com (2603:10b6:8:11d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:57:50 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:57:50 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: David Fonfria <fonfria.david@gmail.com>, "alsa-devel@alsa-project.org"
	<alsa-devel@alsa-project.org>
CC: "sound-open-firmware@alsa-project.org"
	<sound-open-firmware@alsa-project.org>
Subject: RE: [BUG] sof_sdw: no internal speakers on ASUS ExpertBook B5605CAA
 (Panther Lake) from 7.3, TAS2783 reports part_id 0x0000
Thread-Topic: [BUG] sof_sdw: no internal speakers on ASUS ExpertBook B5605CAA
 (Panther Lake) from 7.3, TAS2783 reports part_id 0x0000
Thread-Index: AQHdhZMsXtuhBEckjUy34CmUEXb0w7dRk68ggACEtYCAAGtX8A==
Date: Tue, 8 Dec 2026 03:57:50 +0000
Message-ID: 
 <SJ2PR11MB842428981C9004763CE9C52FFF562@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <axTStG5AvgCTTcqJ@gmail.com>
 <SJ2PR11MB84241DE2C402C08675959C10FF572@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <6b1724c6.a2c876c7.11bc6a.087d@mx.google.com>
In-Reply-To: <6b1724c6.a2c876c7.11bc6a.087d@mx.google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|DS0PR11MB7310:EE_
x-ms-office365-filtering-correlation-id: dba96a92-8e69-4ed9-9ec7-08df54df6da2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: 
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|6133799003|261009223027099003|261021121427099003|261102123227099003|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: 
 HrPYGeViPiKvuVkp6yFmVqkCEmT4AWtrYXOaPWye3KOveMpW+O7ujSQtkGciFL2oYBjxAYKBEwxa1TRda9JL0RxrtFNZnQunw6CO+WkOGYAGzLEmov97TEBCqwKhNHYQ5rB3tIt4sOMs3TJ8mWvVBkFF8gBkxJU5+93vyy2LWEeENsVg7Om9ek2hZQJ0LJsIqoN7H1hkJOtx07Q5Nj/apd7Qxzv9agHS2WlAs8RBtcNa8ai2iL3ude4HJcMYKARoZuWGnMSmiFlIydfkWsDzmGHr0vvk48TxCPCtSSrSxzahpnMuexEdeBrwmGH40Kag1DjUhEd9/MrnM69XcUXyxceapkNIz8TLPqgBaBZL9sq8Xw+5E/Hns5XkPZvkHkOTDk/KXAVMcykiPo21vjx2WlNfzhkfQk1/W+Qv5kG7ZvXkg7ZFBUlTcb3ehWqtlndhwTY1sVUXOTMMRoh2gVJUrULjGZIhefOmUjeHLJPnTWt6gjuH288/x/rdAGdkv7T0hN7MTB29jxGSuxJsDv/lxDPwErf3NVOFC8XjOG68GJUjIKONL+m2QI6sDSmpIl3DKsbiLqmq547OWbyaJdWW2DzbgD2t5wZxXX1L0fCDAjb20vF8P2SrjObNhdt5QlLUjmzhWA9FT8WbX0+F8oknvfqyi9onjxuysKSoKxo9LG8hJN2cCVH5HxwYlzAyISsCc2kaphInIF7UCOzjBC30K8AWKISA2IOYfzNSCxFvL84=
x-forefront-antispam-report: 
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: 
 =?utf-8?B?Z0k5YURvYkxIc0NaR29qVmZzMHdXME5FazdxNzVyWTBLZk52QlFFRE9ucmhj?=
 =?utf-8?B?Wk5ILzJ2eWVIdUFqb21UUWhHLzJJcHNYZ0lvOVNaeXRyYlVNR25aREM2RXlq?=
 =?utf-8?B?V2pZZWE1VGFKTXFpdWFMSFhSNXQ3TXIzRzB4aGF6NHZ6RnNzTDZkNW9ha2RK?=
 =?utf-8?B?S2VkMVUrOWlHNE5ibVlkaDNrSGtzT0RnM29lRU9jRmlhNnkwM25IU2Jud01s?=
 =?utf-8?B?LzRuVEhLY3ViL1E4d3Y5a1JoVVA2Y1BUc3dCeG9vVWJaK3NiVzlZRTd3Rmx2?=
 =?utf-8?B?RnhNMlNqTGlqSkxxZ1F5aDZNOVEvT0g4VEk0NFpEQTJyUGt0TkNyeVF3SEtU?=
 =?utf-8?B?US9RYVFIQWhUdmtSaTVrN0FHdWpPNC9EVFRvY25MeDNzLzREY25vRk5pYndj?=
 =?utf-8?B?MlhLemRBa00xdUVSdlpTUS9QN3lOa2ZQOUVDZWl4NzllNGhzYlFYVzVDUnhJ?=
 =?utf-8?B?SFltODFFMDJJUk9PQ2RzVzRVV1NGMlpCRHMyVnZMc2NyK3JXNldDaTJxdUZa?=
 =?utf-8?B?Slo3UnZrNVRNajFBZjVUNzVmeks5T25jeWc3Um9TQW4zQ0xHL1JaYkhXSUN3?=
 =?utf-8?B?SXM3S3RLNXA1MTRFMEhrVk0wcDdMOERnc1FZclBxa2FtRloyeE1sY3I3SkFu?=
 =?utf-8?B?bnJwbndacTI2eVREVFNWUUtCYU5zdkZzZ0RQZnpLcjNDOEJCclhzNnV0SG4x?=
 =?utf-8?B?Njd1Vk9ob2IybWQwZVNmWEZtMkM3alRBckxDYnVGK2twdGF5eU83QkZ1YTg4?=
 =?utf-8?B?dEhhTldGYSt4THdGbnJTMllKZ1dxUXRDNGxmTXNVMGl1ZDRxMndnUGM1dW9I?=
 =?utf-8?B?Tk42TlBCVWorazVwTDFRN3JqQWMwbHJoVExWVXJqR1BQc3R2SU5xcjRNeU1n?=
 =?utf-8?B?aFBIcDBFRy9ZQ1Nuakw0RndkS3g1ZHJTK2ZoY0hiN3dLQWRQSDBJemc1T3lQ?=
 =?utf-8?B?cGdmaHBxbmhyeitpanpleU83cDR1eFZqZTM2d3dqY1BQWkZqYWQ2c0h3RTV4?=
 =?utf-8?B?eFRNU2lWRC9iYlZPNGdCM01zQkVCZUxKRURTQ1ZaNm5UbStjQzhpNTFCUTBW?=
 =?utf-8?B?WUhza3g4VFJrR21sZ01qbExIbGtqclJXRkJYZmxQcldIMFhQTkhieUx2eGhZ?=
 =?utf-8?B?S2FQbWZSeE9wVHJCb3VMK2FuUEp1OGtFM3FETGNJcHp2aVRldHFjNjJ4bUxr?=
 =?utf-8?B?Y0d6b0dmei9adG1Xb1Y2Q1AwQkVSMG84bk43UmRldHFBUTB0QXVJNVd4Nmxm?=
 =?utf-8?B?azhWTlM2MHNZNHRmSVB0aUZTaTRSR3dHamQreGFJODRTUjNJR3R3YjVPWWN5?=
 =?utf-8?B?R1VDMjBZN1BaVW04NGJXZS81WldpTkpLR3lPcGx2U1B5TTV0OUl5Nmp2Ylo1?=
 =?utf-8?B?L0prbXJUc0FGOU1kQ0hGOUEyaGxwaW04eThmajJ1RFd0ZEREeUdFeFFScEFY?=
 =?utf-8?B?QzFhdkVTVEdzeEQ1ekt4U2FCWG1DL2JYSko3dnVSUm1VNWpHOW9YQncvQ2k3?=
 =?utf-8?B?ZEVkakQrai9UcDFsRmtGcklnMW9EL3FMQjViWHc0YzRlZFhHdFdFL29manpw?=
 =?utf-8?B?YjdldXpEVzdNWEQwVWJmb0R4bUVsKzg5dkVxWGVtQXJabldSQXZ2VVVldDNV?=
 =?utf-8?B?OTBSTURtNmk4QXhFRjRpV0U0T3VML2xCNThUaXlGY1lKaGhPRHM1a2FQMVpr?=
 =?utf-8?B?TGp3ai9vUzlLUnNia1RCcy9aZjdMWEFNbXpHQU9reHMxN3lpeWpDMHFlUmt3?=
 =?utf-8?B?cnpWZnlmRFFHbzBjazg2WlV6R09xZHR0NktFRVBqeHpZYzZNV3F5eWU5YzZz?=
 =?utf-8?B?NFo3RnZINUs1TFpFelJSenlTcmR3aHA2OER0K1I4U291c2IyQVBkVHBIaEdS?=
 =?utf-8?B?U1JvK21hV0U5MlVsYldWRW4xc1N2d2s0clNQMENxZDJJaThyUnJidGd1T1Yz?=
 =?utf-8?B?S2l2akRKczR3eGxRUm1qMzdJU0RmanlTMk9QaHp2cy9iY1IxT0ljdmd4cnJy?=
 =?utf-8?B?VlBrallyWkVrKzlsOXdURFVraVZDM05DK09wMFVsL1hSbXNkb3h5WnpjRncr?=
 =?utf-8?B?YkZ0MG93dmRzQTBibVBWelZFT3E3bXhhdzM4S1ZTWUwvc3pUdTFzbzNpTHJR?=
 =?utf-8?B?WHhyWUhxK2xaa0IxMEFLTVhBdkdQNTAxd2R0ek81VXA3OVM1YVIyTnZpanY1?=
 =?utf-8?B?Qk0vZDF2U0xaSzRIejJ1TGtoRjMrSCtSdWFvd1pod1Z3L2V3endwUGl6bk5V?=
 =?utf-8?B?R0JWQ3R0S2tzcnJaemNJYW9tYk1TYjV2YngvSW4xdGREaDBHekp0cXBRMnBU?=
 =?utf-8?B?Y09DRmI3T1hUbFNEQmgvamRlRS80MEh5dEU4bDYzcFN2eldCdDAwUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: 
 imemu00u9nnK9OeMngql17iDP4H2/VdXPe+j6+hQSJHhHnMqCmtr76pO2mWO4LNZCkjxrnnASqh8BQBVQqTGJNC12OxJkJBkpExxl/cMuDz57+vSzOJn7Ze4Lqso8dmDo4j6JjS4EUQYJeeK9/NVtJCCIp60jVGHA3sNhcvc/IK8uLIRUY8Y1cJo1EyJy4aVT62psnvVh8YXJ8sSe2rOGeyuT9cQc6Kcq+mDHBG+6u96vCGzUYLOXdwa2/qTW2zUFc+VgnYXEolY1rcYMOs1IHBVHcl4mWu4m0+fkY1ZCw/uXW7xWBt4cUXwFy/DDD9jwvFTuSYbJhYGZf8rMN83Bw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 dba96a92-8e69-4ed9-9ec7-08df54df6da2
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 03:57:50.3304
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 
 0IIv2wsGi1YzyKhW8pc1aO4scijqQHDHGERt2VXtwjlVujlqkh9n9YIB+UVtsqM8X7uj0xFMu8e/TvuulZIkHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7310
X-OriginatorOrg: intel.com
Message-ID-Hash: 2SAT6WNHJAFRZQRY3AMF67EO7AJYPM3V
X-Message-ID-Hash: 2SAT6WNHJAFRZQRY3AMF67EO7AJYPM3V
X-MailFrom: bard.liao@intel.com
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2SAT6WNHJAFRZQRY3AMF67EO7AJYPM3V/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

SGkgRGF2aWQsDQoNClRoYW5rcyBhIGxvdCBmb3IgdGhlIGNhcmVmdWwgZm9sbG93LXVwLCB0aGUg
cGVyLWJvb3QgdGFibGUgaXMgdmVyeQ0KdXNlZnVsLg0KDQpVcHN0cmVhbSB2Ny4yLjE1IGRvZXMg
bm90IGhhdmUgYSBQVEwgbWFjaGluZSBtYXRjaCBlbnRyeSBmb3IgVEFTMjc4Mw0Kb24gbGluayAx
ICsgUlQ3MjEgb24gbGluayAzLiBJZiB5b3VyIHdvcmtpbmcgYm9vdHMgcmVhbGx5IHRha2UgYQ0K
bWFjaGluZSBtYXRjaCAoaS5lLiB0aGVyZSBpcyBubyAiTm8gU291bmRXaXJlIG1hY2hpbmUgZHJp
dmVyIGZvdW5kIg0KbGluZSBpbiB0aG9zZSBsb2dzKSwgdGhlIGxpbnV4LW9tYXJjaHkga2VybmVs
IG11c3QgYmUgY2FycnlpbmcgYQ0KcGF0Y2ggdGhhdCBpcyBub3QgdXBzdHJlYW0uIENvdWxkIHlv
dSBjaGVjayB0aGF0IGtlcm5lbCdzIHBhdGNoIHNldD8NCg0KVGhhdCB3b3VsZCBhbHNvIGV4cGxh
aW4gd2h5IHRoZSB3b3JraW5nIGJvb3RzIGFyZSBub3QgYWZmZWN0ZWQgYnkNCnRoZSBEaXNDbyBw
cm9ibGVtOg0KDQotIFdpdGggYSBtYXRjaGluZyBlbnRyeSwgaGRhX3Nkd19tYWNoaW5lX3NlbGVj
dCgpIHJldHVybnMgdGhhdCBlbnRyeQ0KICBkaXJlY3RseS4gVGhlIGRlZmF1bHQgU291bmRXaXJl
IG1hY2hpbmUgZHJpdmVyIHBhdGggaXMgbmV2ZXINCiAgdGFrZW4sIHNvIGZpbmRfYWNwaV9hZHJf
ZGV2aWNlKCkgYW5kIGlzX2VuZHBvaW50X3ByZXNlbnQoKSBhcmUNCiAgbmV2ZXIgY2FsbGVkLCBh
bmQgdGhlIG1pc3NpbmcgZnVuY3Rpb24gdHlwZSBkb2VzIG5vdCBtYXR0ZXIuDQoNCi0gVGhlIG1h
Y2hpbmUgZHJpdmVyIGNoZWNrcyB0aGUgZW5kcG9pbnRzIGFnYWluIGxhdGVyLCBpbg0KICBhc29j
X3Nkd19wYXJzZV9zZHdfZW5kcG9pbnRzKCkuIFRoZXJlLCBhIGNvZGVjIHRoYXQgaGFzIG9ubHkg
b25lDQogIGVuZHBvaW50IChhZHJfZGV2LT5udW1fZW5kcG9pbnRzID09IDEsIGFzIHdpdGggdGhl
IFRBUzI3ODMpIGlzDQogIGFzc3VtZWQgdG8gYWx3YXlzIGhhdmUgdGhhdCBlbmRwb2ludCBwcmVz
ZW50LiBUaGUgU0RDQSBEaXNDbyB0YWJsZQ0KICBpcyBvbmx5IGNoZWNrZWQgZm9yIGNvZGVjcyB3
aXRoIG1vcmUgdGhhbiBvbmUgZW5kcG9pbnQuIFNvIHRoZQ0KICBhbXBsaWZpZXIgREFJIGxpbmsg
aXMgY3JlYXRlZCByZWdhcmRsZXNzIG9mIHRoZSBEaXNDbyB0YWJsZS4NCg0KLSBXaXRob3V0IGEg
bWF0Y2ggZW50cnksIHRoZSBkZWZhdWx0IG1hY2hpbmUgZHJpdmVyIGJ1aWxkcyB0aGUNCiAgZW5k
cG9pbnQgbGlzdCBmcm9tIHRoZSBTRENBIGZ1bmN0aW9ucyByZXBvcnRlZCBieSB0aGUgQklPUy4g
U2luY2UNCiAgdGhlIFRBUzI3ODMgZnVuY3Rpb24gdHlwZSBjYW5ub3QgYmUgcmVhZCwgbm8gU21h
cnRBbXAgZnVuY3Rpb24gaXMNCiAgZm91bmQsIHRoZSBhbXBsaWZpZXIgZW5kcG9pbnQgaXMgZHJv
cHBlZCwgYW5kIHRoZXJlIGlzIG5vIHNwZWFrZXINCiAgUENNLiBUaGF0IGlzIHdoYXQgeW91IHNl
ZSBvbiB0aGUgZmFpbGluZyBib290cy4NCg0KSG93ZXZlciwgeW91ciBwb2ludCAxKSBzYXlzIHRo
ZSB3b3JraW5nIGJvb3QgYWxzbyBmYWxscyBiYWNrIHRvIHRoZQ0KZGVmYXVsdCBtYWNoaW5lIGRy
aXZlci4gV2l0aCB1cHN0cmVhbSBjb2RlLCB0aGF0IGNvbWJpbmF0aW9uIChkZWZhdWx0DQptYWNo
aW5lIGRyaXZlciArICJmdW5jdGlvbiB0eXBlIG9ubHkgc3VwcG9ydGVkIGFzIERpc0NvIGNvbnN0
YW50IikNCmNhbm5vdCBwcm9kdWNlIHRoZSAxYW1wIHRvcG9sb2d5LiBJZiB0aGF0IGlzIHJlYWxs
eSB3aGF0IGhhcHBlbnMsIGl0DQphZ2FpbiBzdWdnZXN0cyB0aGUga2VybmVsIGRpZmZlcnMgZnJv
bSB1cHN0cmVhbS4gRm9yIGV4YW1wbGUsIGl0IG1heQ0KY2FycnkgdGhlICJTa2lwIGVuZHBvaW50
IHByZXNlbmNlIGNoZWNrIGZvciBzaW5nbGUtREFJIGNvZGVjcyIgY2hhbmdlDQpmcm9tIGh0dHBz
Oi8vZ2l0aHViLmNvbS90aGVzb2Zwcm9qZWN0L2xpbnV4L3B1bGwvNTk4Niwgd2hpY2ggd2FzDQpu
ZXZlciBtZXJnZWQuDQoNClVwc3RyZWFtIG1hY2hpbmUgc2VsZWN0aW9uIGRlcGVuZHMgb25seSBv
biB0aGUgQUNQSSB0YWJsZXMgYW5kIHRoZQ0KbWFjaGluZV9jaGVjayBjYWxsYmFja3MsIHNvIHdp
dGggaWRlbnRpY2FsIEFDUEkgdGFibGVzIGFuZCB0aGUgc2FtZQ0Ka2VybmVsIGJ1aWxkIGl0IHNo
b3VsZCBub3QgY2hhbmdlIGZyb20gYm9vdCB0byBib290LiBNeSBndWVzcyBpcw0KdGhhdCB0aGUg
bW9kdWxlcyBhY3R1YWxseSBsb2FkZWQgZGlmZmVyIGJldHdlZW4geW91ciB3b3JraW5nIGFuZA0K
ZmFpbGluZyBzdGF0ZXMuIENvdWxkIHlvdSBjb21wYXJlIHRoZSBmb2xsb3dpbmcgaW4gYm90aCBz
dGF0ZXM/DQoNCiAgY2F0IC9wcm9jL2NtZGxpbmUNCiAgbHMgL2V0Yy9tb2Rwcm9iZS5kLyAvdXNy
L2xpYi9tb2Rwcm9iZS5kLyAoYW5kIHRoZWlyIGNvbnRlbnRzKQ0KICBjYXQgL3N5cy9tb2R1bGUv
c25kX3NvY19hY3BpX2ludGVsX21hdGNoL3NyY3ZlcnNpb24NCiAgY2F0IC9zeXMvbW9kdWxlL3Nu
ZF9zb2ZfaW50ZWxfaGRhX2dlbmVyaWMvc3JjdmVyc2lvbg0KICBjYXQgL3N5cy9tb2R1bGUvc25k
X3NvY19zb2Zfc2R3L3NyY3ZlcnNpb24NCiAgIyBsaXN0IHNvdW5kIG1vZHVsZXMgaW4gdGhlIGlu
aXRyYW1mcywgZS5nLiBvbmUgb2Y6DQogIGxzaW5pdGNwaW8gL2Jvb3QvPGluaXRyYW1mcyBpbWFn
ZT4gfCBncmVwIC1pIHNuZCAgIChta2luaXRjcGlvKQ0KICBsc2luaXRyZCAvYm9vdC88aW5pdHJh
bWZzIGltYWdlPiB8IGdyZXAgLWkgc25kICAgICAoZHJhY3V0KQ0KICBsc2luaXRyYW1mcyAvYm9v
dC88aW5pdHJkIGltYWdlPiB8IGdyZXAgLWkgc25kICAgICAoRGViaWFuL1VidW50dSkNCg0KUGxl
YXNlIGFsc28gc2VuZCB0aGUgZnVsbCBkbWVzZyBmcm9tIG9uZSB3b3JraW5nIGFuZCBvbmUgZmFp
bGluZw0KYm9vdCBvZiB0aGUgc2FtZSA3LjIuMTUtNCBrZXJuZWwuIFRoZSBhY3BpZHVtcCB3b3Vs
ZCBiZSB3ZWxjb21lIHRvby4NCg0KVGhhdCBzYWlkLCBJIHN0aWxsIHRoaW5rIHRoZSBiZXN0IHNv
bHV0aW9uIGlzIGZvciB0aGUgQklPUyB0byBiZQ0KZml4ZWQsIGkuZS4gZm9yIHRoZSBUQVMyNzgz
IEZ1bmN0aW9uIFRvcG9sb2d5IGNvbnRyb2wgdG8gcHJvdmlkZSBhDQoibWlwaS1zZGNhLWNvbnRy
b2wtZGMtdmFsdWUiLCBhcyBkZXNjcmliZWQgaW46DQoNCiAgaHR0cHM6Ly9naXRodWIuY29tL3Ro
ZXNvZnByb2plY3QvbGludXgvaXNzdWVzLzU3NjANCg0KSWYgYSBrZXJuZWwgcXVpcmsgaXMgbmVl
ZGVkIGZvciB0aGlzIGJvYXJkIGluIHRoZSBtZWFudGltZSwgcGxlYXNlDQpyZWZlciB0bzoNCg0K
ICBodHRwczovL2dpdGh1Yi5jb20vdGhlc29mcHJvamVjdC9saW51eC9wdWxsLzYwNTcNCg0KSXQg
YWRkcyBhIERNSS1iYXNlZCBmdW5jdGlvbiB0eXBlIHF1aXJrIGZvciB0aGUgVEFTMjc4MyBvbiB0
aGUgSFANCk9tbmlCb29rIFVsdHJhIDE0LCBhbmQgYW4gZW50cnkgZm9yIHRoZSBBU1VTIEV4cGVy
dEJvb2sgQjU2MDVDQUEgY2FuDQpiZSBhZGRlZCB0aGUgc2FtZSB3YXkuIFBsZWFzZSB0ZXN0IGl0
IG9uIHlvdXIgbWFjaGluZSBhbmQgbGV0IHVzDQprbm93IHRoZSByZXN1bHQsIGlkZWFsbHkgd2l0
aCB0aGUgZnVsbCBkbWVzZy4NCg0KVGhhbmtzLA0KQmFyZA0KDQo+IC0tLS0tT3JpZ2luYWwgTWVz
c2FnZS0tLS0tDQo+IEZyb206IERhdmlkIEZvbmZyaWEgPGZvbmZyaWEuZGF2aWRAZ21haWwuY29t
Pg0KPiBTZW50OiBUdWVzZGF5LCBEZWNlbWJlciA4LCAyMDI2IDU6MjggQU0NCj4gVG86IGFsc2Et
ZGV2ZWxAYWxzYS1wcm9qZWN0Lm9yZw0KPiBDYzogTGlhbywgQmFyZCA8YmFyZC5saWFvQGludGVs
LmNvbT47IHNvdW5kLW9wZW4tZmlybXdhcmVAYWxzYS1wcm9qZWN0Lm9yZw0KPiBTdWJqZWN0OiBS
RTogW0JVR10gc29mX3Nkdzogbm8gaW50ZXJuYWwgc3BlYWtlcnMgb24gQVNVUyBFeHBlcnRCb29r
DQo+IEI1NjA1Q0FBIChQYW50aGVyIExha2UpIGZyb20gNy4zLCBUQVMyNzgzIHJlcG9ydHMgcGFy
dF9pZCAweDAwMDANCj4gDQo+IEhpIEJhcmQsDQo+IA0KPiBUaGFua3MgZm9yIHRoZSBwb2ludGVy
cy4gVHdvIGFuc3dlcnMgdG8geW91ciBxdWVzdGlvbnMsIGFuZCB0aGVuIGEgY29ycmVjdGlvbg0K
PiB0byBteSBvd24gcmVwb3J0Lg0KPiANCj4gMSkgVGhlIERpc0NvIG1lc3NhZ2UgaXMgcHJlc2Vu
dCBvbiB0aGUga2VybmVsIHRoYXQgd29ya3MsIHRvby4gVGhpcyBpcyBmcm9tDQo+IHRoZSBib290
IEkgYW0gcnVubmluZyByaWdodCBub3cgKDcuMi4xNS00KToNCj4gDQo+ICAgYWNwaSBkZXZpY2U6
M2M6IGZ1bmN0aW9uIHR5cGUgb25seSBzdXBwb3J0ZWQgYXMgRGlzQ28gY29uc3RhbnQNCj4gICBh
Y3BpIGRldmljZTozZTogZnVuY3Rpb24gdHlwZSBvbmx5IHN1cHBvcnRlZCBhcyBEaXNDbyBjb25z
dGFudA0KPiAgIGFjcGkgZGV2aWNlOjM5OiBTRENBIGZ1bmN0aW9uIFVBSiAodHlwZSA2KSBhdCAw
eDENCj4gICBhY3BpIGRldmljZTozYTogU0RDQSBmdW5jdGlvbiBTbWFydE1pYyAodHlwZSAzKSBh
dCAweDINCj4gICBzb2YtYXVkaW8tcGNpLWludGVsLXB0bCAwMDAwOjAwOjFmLjM6IFVzaW5nIGZ1
bmN0aW9uIHRvcG9sb2dpZXMgaW5zdGVhZA0KPiBpbnRlbC9zb2YtaXBjNC10cGxnL3NvZi1wdGwt
ZHVtbXkudHBsZw0KPiAgIHNvZi1hdWRpby1wY2ktaW50ZWwtcHRsIDAwMDA6MDA6MWYuMzogbG9h
ZGluZyB0b3BvbG9neSAwOiBpbnRlbC9zb2YtaXBjNC0NCj4gdHBsZy9zb2Ytc2RjYS0xYW1wLWlk
Mi50cGxnDQo+ICAgLi4uDQo+ICAgY2FyZCAwOiBzb2Zzb3VuZHdpcmUgW3NvZi1zb3VuZHdpcmVd
LCBkZXZpY2UgMjogU3BlYWtlciAoKikgW10NCj4gDQo+IFNvIHRoZSB0d28gVEFTMjc4MyBkbyBu
b3QgcmVnaXN0ZXIgYSBTbWFydEFtcCBmdW5jdGlvbiBoZXJlIGVpdGhlciAtIG9ubHkNCj4gVUFK
DQo+IGFuZCBTbWFydE1pYyAtIGFuZCB0aGUgZmFsbGJhY2sgdG8gdGhlIGRlZmF1bHQgbWFjaGlu
ZSBkcml2ZXIgd2l0aCBmdW5jdGlvbg0KPiB0b3BvbG9naWVzIGhhcHBlbnMgb24gYm90aCBrZXJu
ZWxzOyA3LjIuMTUgc3RpbGwgbG9hZHMgc2RjYS0xYW1wLWlkMiBhbmQNCj4gY3JlYXRlcyB0aGUg
U3BlYWtlciBQQ00uIHBhcnRfaWQgMHgwMDAwIGlzIGFsc28gd2hhdCBBQ1BJIGRlY2xhcmVzIGZv
ciBib3RoDQo+IGFtcHMgaW4gdGhpcyB3b3JraW5nIGJvb3QsIHRoZSBTb3VuZFdpcmUgZGV2aWNl
cyBhcmUgc3RpbGwgbmFtZWQNCj4gDQo+ICAgc2R3OjA6MTowMTAyOjAwMDA6MDE6OSAgIHN0YXR1
cz1BdHRhY2hlZA0KPiAgIHNkdzowOjE6MDEwMjowMDAwOjAxOmMgICBzdGF0dXM9QXR0YWNoZWQN
Cj4gDQo+IFNvIG5laXRoZXIgdGhlIERpc0NvIG1lc3NhZ2Ugbm9yIHRoZSAweDAwMDAgYWxvbmUg
aXMgYSByZWxpYWJsZSBkaXNjcmltaW5hdG9yDQo+IG9uIHRoaXMgYm9hcmQuDQo+IA0KPiAyKSBC
SU9TIGFuZCBrZXJuZWxzOiBCSU9TIGlzIEI1NjA1Q0FBLjMwMCAoMDMvMTcvMjAyNikgb24gZXZl
cnkgYm9vdCBhbmQNCj4gZnd1cGRtZ3IgaGFzIG5vIGZpcm13YXJlIHVwZGF0ZSBoaXN0b3J5IGF0
IGFsbC4gTmVpdGhlciBrZXJuZWwgaXMgc3RvY2sgQXJjaA0KPiAibGludXgiOiBib3RoIGFyZSBs
aW51eC1vbWFyY2h5LCB0aGUga2VybmVsIGJ1aWx0IGJ5IHRoZSBPbWFyY2h5DQo+IGRpc3RyaWJ1
dGlvbiAoNy4yLjE1LTQgYW5kIDE6Ny4zLjYtMTEpLCB3aXRob3V0IGxvY2FsIHBhdGNoZXMuIHNv
Zi1maXJtd2FyZSwNCj4gYWxzYS11Y20tY29uZiBhbmQgdGhlIFRBUzI3ODMgZmlybXdhcmUgYmxv
YnMgZGlkIG5vdCBjaGFuZ2UgYmV0d2VlbiB0aGUNCj4gYm9vdHMuDQo+IA0KPiAzKSBUaGUgY29y
cmVjdGlvbjogbXkgIjcuMi4xNSB3b3JrcywgNy4zLnggZG9lcyBub3QiIGZyYW1pbmcgZG9lcyBu
b3Qgc3Vydml2ZQ0KPiBtb3JlIGRhdGEuIEkgaGF2ZSBwZXItYm9vdCBrZXJuZWwgbG9ncywgYW5k
IHdpdGggdGhlIHZlcnkgc2FtZSA3LjIuMTUtNCBidWlsZA0KPiBJIGdldCBib3RoIG91dGNvbWVz
Og0KPiANCj4gICA3LjIuMTUtNCwgRGVjIDUgKGJlZm9yZSBkaXN0cm8gdXBkYXRlKSAgIG1hY2hp
bmUgbWF0Y2gsIDFhbXAgdG9wb2xvZ3kNCj4gICA3LjMuNi0xMSwgIERlYyA2ICAgICAgICAgICAg
ICAgICAgICAgICAgIG5vIG1hdGNoLCBmdW5jdGlvbiB0b3BvbG9naWVzIG9ubHkNCj4gICA3LjIu
MTUtNCwgRGVjIDYgKGFmdGVyIGRpc3RybyB1cGRhdGUpICAgIG5vIG1hdGNoLCBmdW5jdGlvbiB0
b3BvbG9naWVzIG9ubHkNCj4gICA3LjIuMTUtNCwgRGVjIDcgKGRpc3RybyB1cGRhdGUgcmV2ZXJ0
ZWQpIG1hY2hpbmUgbWF0Y2gsIDFhbXAgdG9wb2xvZ3kNCj4gDQo+IFRoZSBmYWlsdXJlIGZvbGxv
d3MgYSBkaXN0cmlidXRpb24gdXBkYXRlIChPbWFyY2h5IDQuNSAtPiA0LjYsIHdoaWNoIGJyb3Vn
aHQNCj4gdGhlIDcuMy42IGtlcm5lbCB0b2dldGhlciB3aXRoIHVzZXJzcGFjZSBjaGFuZ2VzKSwg
bm90IHRoZSBrZXJuZWwgdmVyc2lvbjoNCj4gcmV2ZXJ0aW5nIHRoYXQgdXBkYXRlIGJyb3VnaHQg
YXVkaW8gYmFjayBvbiB0aGUgc2FtZSA3LjIuMTUga2VybmVsLiBTbyB0aGlzDQo+IGlzIGEgYm9v
dC10by1ib290IGRpZmZlcmVuY2Ugb24gdGhpcyBtYWNoaW5lLCBhbmQgSSBkbyBub3Qgd2FudCB0
byBzZW5kIHlvdQ0KPiBhZnRlciBhIDcuMyByZWdyZXNzaW9uIHRoYXQgbXkgb3duIGxvZ3MgZG8g
bm90IHN1cHBvcnQuDQo+IA0KPiBXaGF0IEkgc3RpbGwgY2Fubm90IGV4cGxhaW4gaXMgdGhlIG1l
Y2hhbmlzbS4gT24gdGhlIGZhaWxpbmcgYm9vdHMgdGhlDQo+IGRlZmF1bHQgbWFjaGluZSBkcml2
ZXIgcmVwb3J0cyBubyBtYXRjaCBhbmQgdGhlIGFtcCBkaXNhcHBlYXJzIGZyb20gdGhlDQo+IGZ1
bmN0aW9uIHRvcG9sb2d5IHNldDsgb24gdGhlIHdvcmtpbmcgYm9vdHMgaXQga2VlcHMgaXQsIGZy
b20gaWRlbnRpY2FsIEFDUEkNCj4gdGFibGVzLiBJZiB5b3UgaGF2ZSBhIGh1bmNoIGFib3V0IHdo
YXQgb24gdGhlIGRyaXZlciBzaWRlIGNvdWxkIGJlIG9yZGVyLSBvcg0KPiB0aW1pbmctc2Vuc2l0
aXZlIHRoZXJlLCBJIGFtIGhhcHB5IHRvIHRlc3QgaXQuIEkgc3RpbGwgaGF2ZSBib3RoIGtlcm5l
bHMgYW5kDQo+IHRoZSBwcmV2aW91cyBkaXN0cm8gc3RhdGUsIGFuZCBJIGNhbiBzdXBwbHkgZnVs
bCBkbWVzZyBmcm9tIGEgZmFpbGluZyBhbmQgYQ0KPiB3b3JraW5nIGJvb3QsIGFjcGlkdW1wLCBh
bmQgdGhlIF9EU0Qgb2YgYm90aCBUQVMyNzgzIChBZGRyZXNzIDB4OSBhbmQNCj4gMHhjKSBzbw0K
PiB5b3UgY2FuIGNoZWNrIG1pcGktc2RjYS1jb250cm9sLTB4NS1zdWJwcm9wZXJ0aWVzIGRpcmVj
dGx5Lg0KPiANCj4gQW5kIGlmIHRob3NlIHByb3BlcnRpZXMgcmVhbGx5IGFyZSBtaXNzaW5nIG1p
cGktc2RjYS1jb250cm9sLWRjLXZhbHVlLCB0aGUNCj4gQklPUyByb3V0ZSBmcm9tICM1NzYwIGlz
IHdvcnRoIGhhdmluZyBhbnl3YXkgLSBJIGp1c3QgY2Fubm90IHRlbGwgeWV0IHdoZXRoZXINCj4g
aXQgaXMgd2hhdCBzZXBhcmF0ZXMgbXkgd29ya2luZyBhbmQgZmFpbGluZyBib290cy4NCj4gDQo+
IFRoYW5rcywNCj4gRGF2aWQgRm9uZnJpYQ0K
