Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40850606A322
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=geQ8OMpm;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M3tJnME6
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BE76E60307;
	Thu,  3 Dec 2026 14:05:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BE76E60307
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796303154;
	bh=eHSonzAHQn201k+iPcMOHJCtOF8fUtvln3ChxbSPMW0=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=geQ8OMpmfXTn12rjvt1pvgEnlxrGBtlfcvg1zBAa3blsZ5yDvNmHq+v4QWVe8DPGO
	 nq/Eog6GTb/BqqebTHkv/P79HvWxP6hbgTfYrMj/eit46SPxDhSl0G5LHsScdLqJ49
	 7WnJ8qK8XtRSdByMIGIPWOVnqvV4gQ7+splFiuPI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 28DD9F804CF; Thu,  3 Dec 2026 14:05:22 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2B27BF805F6;
	Thu,  3 Dec 2026 14:05:22 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A67A8F80552; Thu,  3 Dec 2026 14:05:14 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796303113;
	b=XrDLuW/XYDQLN6Ff/e8Sj4cytkmrRhTHdLcW0WC10W/r+84y7e2/AuE8bcDp8XY8+rOW
	 abJjO9za7OQ5ucop71McxbvM8sRjNvvyreTFjOvWab3i0C70LuHWnJHdbdhUderKTU6yi
	 MW+V0qfXY+6EskcukLe1gz5Q0jLqlnMZ9u1SSlBF60oS5drkfhEq36RbO8jnafyRyqEKU
	 /cjzqa+Bz5QUL5J8/mqjoGEdYwjyUtdRFzp18nj4lr1R+PmrnpyID3BC0SQjzq9Cj/pL2
	 RevA8kLCz6J+/o5TgDSh7lZ/aCF2gbDj2MwFlsgeG2qt8zOwIf6LnZ8Jq3JSU4z+1Rg==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796303113;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=eHSonzAHQn201k+iPcMOHJCtOF8fUtvln3ChxbSPMW0=;
	b=Rp/XO44xjQAWzl3gR1qZHuWLNp6Rjm2wYz6zGoXouitvzHkQxmHeeel1OWzGNWSDIP4j
	 JDnh6fdGmcCkPtO6vWnjCMxAXnW2qf5cnzrR8pwBpTtvzZA9kWaQsfOxT0Y00+5ORmLXa
	 JnD7osF3q9J6s5F5pQDf3KOKifp1EAyG+Ewfu9c/RR1idZ4Jfet5SGETzrU6qpKrmVBwZ
	 JmoHXh+ZEBf0pEfBLfQFaHlJKejf7UwTtJIN0bbRyGA5RX/PaJS+17+n8+nYlDU3xEQg4
	 qtufKaezzplwhEuXOV7zMsegDlN/n6G6F8qiWYdzCGZokbRLxuIGWwsw2QQg8iep41A==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=M3tJnME6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 71E35F8012A
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 14:05:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 71E35F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=M3tJnME6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796303112; x=1827839112;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=eHSonzAHQn201k+iPcMOHJCtOF8fUtvln3ChxbSPMW0=;
  b=M3tJnME6mGAThQf48Y8q7BuJHXOIC4PRDjMra79f9mkTw2UVPZVe99uA
   0ZLrTzPRZgNt+WCCi/F8QqB1wLVOXrLQ8ADCr2E15biaIxC8TTXwpoVHm
   L+UH903zu4ULzZ8pCJsxv4js8C+EJoF0w9b8yEBDy62gVfNxtwbCAiOnn
   QdKm8WrTl4HX0Z1XwkgKHXkDfDneNOSqqcYx8xMMhkkkXaebVqxV1a2VD
   XpVVtGTqeFlUNWBWLYslcU3JKi/1iMlNcJbNtR19j042fTBIPfipPXHGr
   op4LbqT8TPWKNXos+iH0f2lPhzDhgVyLlo8HO0JldwnWx4rqIKiDVSciR
   Q==;
X-CSE-ConnectionGUID: BD5fMNk2RyCv6y/XjGgn/Q==
X-CSE-MsgGUID: CaChtaE8TM+cGKZ2EguQqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5234660"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400";
   d="scan'208";a="5234660"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:05:06 -0800
X-CSE-ConnectionGUID: JPxQ9T/VQmWYZqstuK1cmQ==
X-CSE-MsgGUID: BKGFDG+kRvuoUbMP/Dewvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400";
   d="scan'208";a="14047601"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:05:06 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:05:06 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 05:05:06 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.33)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:05:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uWspbC+RnocG8VliAot4TVMXrTSehcJK7NcU9Eu0xADfQeV6O0kittLKk5UZ6mgqga0078LL+2zv31f9hE+h8DJ83E+pC/u/qVfniKyIgH7iF6WYc+d3gPgFD8SUWsv+hi65HFU2u4DC9qxBQm3V852D9O9FrhRdIgANUjm+sAnZNA708x2+Lpy2s6adtd0c7rrVzGS/JuXKu8afSpaS+DlZdxTLcKRPguligYa8RNQPApHu5sFnSC3yj0WAtEOSuSp8sQ0Qp8YCFWct01TU+9Z08fo/w7bbj5QLBrem7I3ZbuRfa4KkzwFHjJxAoYk7NElpt82QTHa15tS35/KbXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eHSonzAHQn201k+iPcMOHJCtOF8fUtvln3ChxbSPMW0=;
 b=DzYXIAqxyXQ0W3ljNNMHbYfgxuNNLnNdn4X5gaD6b1Kh5F8ImOj1Z5gX1pfMwe3hfmn0mMQkCTvmi+Y9VXT1Kn+yZkpuO1+WQW7gXWZgDH6VJrYHOrlbBnGgNFmDo1y0pevR0z36ByL70Y1PJNWP+iURu/ymvA6hrrarsuz9WGKV8Jb9z8B4Sf0e1ItcRsc9hxEGtMx+yoouKVZ5Sda6Z1jX581v35e1tE38rVl1NJVYm/9CoK4NCUpyzQVedWxslHGO0dCgtXlerbhVppi2cDfpTSuj9AbH97QqB7d22nF4NEQmQNnwbycjmnnEtqH15Yig1zSX/RI6yZhh1tOd9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by SA3PR11MB992341.namprd11.prod.outlook.com (2603:10b6:806:58b::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 13:05:03 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 13:05:03 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: Vishranth Arunkumar <vishranth.ak@gmail.com>,
	"alsa-devel@alsa-project.org" <alsa-devel@alsa-project.org>
CC: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"broonie@kernel.org" <broonie@kernel.org>, "pierre-louis.bossart@linux.dev"
	<pierre-louis.bossart@linux.dev>, "yung-chuan.liao@linux.intel.com"
	<yung-chuan.liao@linux.intel.com>, "shumingf@realtek.com"
	<shumingf@realtek.com>
Subject: 
 =?utf-8?B?UkU6IFtCVUddIHNvZl9zZHc6IE1TSSBTdGVhbHRoIDE2IEFJKyBCM1dIIA==?=
 =?utf-8?B?4oCUIG1pc3NpbmcgU0RDQSBib2FyZCBtYXRjaCBjYXVzZXMgMWFtcCB0b3Bv?=
 =?utf-8?Q?logy_selection_and_silent_internal_speakers?=
Thread-Topic: 
 =?utf-8?B?W0JVR10gc29mX3NkdzogTVNJIFN0ZWFsdGggMTYgQUkrIEIzV0gg4oCUIG1p?=
 =?utf-8?B?c3NpbmcgU0RDQSBib2FyZCBtYXRjaCBjYXVzZXMgMWFtcCB0b3BvbG9neSBz?=
 =?utf-8?Q?election_and_silent_internal_speakers?=
Thread-Index: AQHdTxBVIT8vb4ne90utA41x6el7DbdLX1GAgABPRkA=
Date: Thu, 3 Dec 2026 13:05:03 +0000
Message-ID: 
 <SJ2PR11MB84242AAB8C3C96D834B54A31FF4B2@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: 
 <CAL-UiWg5=ouP=GLGsoZov1WtuEmTMhHNpccUE9A2mu=QNVwJFA@mail.gmail.com>
 <CAL-UiWjCjvtiWojCot=46K_jThmS5qPWzT-L-bJwWLBWcNin3g@mail.gmail.com>
In-Reply-To: 
 <CAL-UiWjCjvtiWojCot=46K_jThmS5qPWzT-L-bJwWLBWcNin3g@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|SA3PR11MB992341:EE_
x-ms-office365-filtering-correlation-id: 652caa13-2ef4-4a7d-85c8-08df513e0b89
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: 
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: 
 QrBJ6TOH2j4olk8sFsDLi+J+ua4U/ximaiCx7LMBU6w2uS1/gNGOCamRh8UoyoTJ0wuwI7BBPPdhLP/ZEPrNMN+A1OxB1vhq0WM3wZopCJ58+Oo6tJLcidRW3vudErhxF/iMswuzM6x3DO1KB0FFgU1nNp7XdTD+99ilopKVzpIg8YY4nAeBypDYWz/4P0uIBWxeyXTHqCD3E0zzujlW8eyDgUmuhGKJfgnp9avIvpYjyLlc0Jt8jJal16aVq3dCILELhJkfcPhPoIlSE+EoUhx7ojxvFHvns9kfoAe82RiKPB44nansUdPd4gQEnsVtqIaiaLBNNgWB5Mo3bmtchUC3ikH3wmEZQKv2c9GpsxeQpYG3dq2JEwuTfCNbrNrSfwXZ5cTSd0l6EhSBm+UK/BCWnUMN/TIXXnsDMJco+n8b8atrpA58nP3ExV4hF71OeIN2fpa+hMiKE793qXeKiTxmNvMn3gCOJYz4Plfa0rp2TPdodnpQuqfUSAgCZ1wj8CC2/RhjJZmgdxBT+MnMPvt+HFXN5mZPKWKONmQ1JMqRysEQ95KITZWVpENvpqLAZQVtPJAF9a5mxwxYvBHLMNCPAG1GbPf/Jq0r5IGgaZdQwt0VxeITnsFd33XC60kMY+ubSSMDFEkVDCE/aa0ECrbOsdpTAopVaNEewzC2QXHY/BILy9IMyy3L4siFgovEgIKK30+q2/KbIW7lE5ORGlzfV0UTqHU/pO3GtjNSkg0=
x-forefront-antispam-report: 
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: 
 =?utf-8?B?SDZvZjFwMG1XaGJKSjJscXZlbkVvWUtvY1luY0t3Vmk1aUE0Q1lZeVNRellu?=
 =?utf-8?B?T3NzQ0ZRS2J1Y1JkR1kzcHJrRGxMMlQyNkV5OWxtZy9KVTlDTElnLzgwU09Q?=
 =?utf-8?B?R3JXcFRwMEp4SmNtcEY3ZUVLVisyYTVYQmQvaHF1MmZmTnhSSnVEQ0xKVHBI?=
 =?utf-8?B?OStrdU5yZngzaW5OSEltL1RNWUpLUXR2c1h3Ukg4N1JrcVZVVGVkODdYWFkv?=
 =?utf-8?B?eFVaa2hwRmFLdUVHbHlkcUJIQlpwL3dsZ09vSHZHU2dlTmNGWkFMUXo0Z25u?=
 =?utf-8?B?R3p5OTFad3Awb2ZEdU4wYXFKd1Q1MVNoRHFnZ2RyVWRReWRMTlJ3bzdmbXBj?=
 =?utf-8?B?Undqa3Z3UnI5a0VtYWR3Z2VZWVVtb1JjbEJlUEVabVVXUEl1ZHlnQ0J5U2JJ?=
 =?utf-8?B?RlRGaEY5bC9JZFRhOERqNWtVWGM2N1ZCZjV0bjF6cWFWM0t0UVNJaGdleGsr?=
 =?utf-8?B?U01pcjIvU2owR2ZBNUsxYzJBTlRnV1krWkNkelkzWktCV1ZBb3h2VVd4YSto?=
 =?utf-8?B?WFdNL1ZtNzFDaXRUUmFlZEZ2czNINUY4cVNnOEZYMGtXT0R2SHFWSFNNUVFX?=
 =?utf-8?B?WWE3SjZzMXVOM1ZSR3ZRUEZhY082Tm9HV3JMNHE3bDc2R2RoMmp6ZmNHMEdX?=
 =?utf-8?B?dXpIOUt2OFBXUjkyREFJeXB4SzhTbXdESmtoYmpTK3BuT3BmbTFvWi8zc3Jl?=
 =?utf-8?B?VzlaMC8xRG9VbkJOSDkrVmR1YS9XRGRtM1dmWGgwQjExTjdzc2R4R2JaRlRo?=
 =?utf-8?B?K1MzS0dIOW1sTWJud2plNys1YmJWY2V2RXhsMXg4SGxITkdpeHVBRjZvQ1VT?=
 =?utf-8?B?SUVtS1FzZzBaWUdObzM2STQ3UnVPU211THNQMHdCcnVUV1dhZHY2WWVaa3pI?=
 =?utf-8?B?ZFNnOXN0dlFPRkgwMzcrYmJRTTN6OGd5ZXFMeWZ2NFg0WXBBZnlvRWFld25x?=
 =?utf-8?B?QjdQemlkS0JHTU94T2djUm9VbkdpbXl1TmR0V2YzekgvbTNUOWdyd3VPRWor?=
 =?utf-8?B?enJuVUtJMFpFNXRpOVBDV1RtOUNZTURBWkdDbWtkSFJhQUh4MTV5T1pJTElv?=
 =?utf-8?B?RmU5YnhzejExQVlteTN3NGdJSHRMYXNzQUIyTC9yaEtEY1NMcUpRR210a0Nu?=
 =?utf-8?B?UWQvM0tSSURrWW1Ia2k4OFRoVzBpM0FJVlhFV3RzWEUySTMxVVhocC80bXZG?=
 =?utf-8?B?ek9Cd3gwVXJqK2lDZUVKSXo2M0oyYTVyVE14SGJCRk9iR3Izb2VTdzFVUTM3?=
 =?utf-8?B?dGJaVmNOSnFHemVMRVQ4VEtFVWpPbFEvc09nU2p6a0ZjZzZpbWFpZ3BFNktH?=
 =?utf-8?B?UkgzRVZKaEg5eVdQY0ZTUUY0cDZjY0xRR1UvanlSWjZQcUkxYzlPbUlyTnhS?=
 =?utf-8?B?Q3pFNlpaSVdrL3lVWVlBUWR0R2ErL3NhZjVXS0twQko1MmYxWE5ra0kzVjR1?=
 =?utf-8?B?VVNOY3JpVHg1QUdWc2VCMXQvbzRhT0p2NUpNejkyRWFDT2MxcTROVHZLMWRp?=
 =?utf-8?B?TVB3cVBOMExtelN4a0lHblAxYUxpdndES3htbWdTRkZtY1dYZ1RMSTU2bExs?=
 =?utf-8?B?M0RkcjNBMFdHV3c5TGNxV2dZZ3lkcXJ6ZUhpM2Nxbk1rYW1kUkN3dGxNajBk?=
 =?utf-8?B?aHJDd0t1eTNGSmpjdmJKQ0VGRnpWQ1dmUWF2Y1l2bUZOUXdRK1VhY2loVXgz?=
 =?utf-8?B?L1loR0ErTmI1c0dCMy8xWUV5bldvMFRhb1pMZDBCb3FIUjFpYXhweVJwV0Jt?=
 =?utf-8?B?dkxEVHBYcGN2bzBobkVscGlvVWJSN0t3cm00VTVXRUVLY1I3em1Ma084NGxX?=
 =?utf-8?B?STdQRkNHaDNsN1JZK2YzWUtqeVlaaHdJN1BkeUhoMkhyWkY1QVVUL0NjUDh0?=
 =?utf-8?B?bmJLeWt2ZnJVTmQ0aXkwT091SlNCRHF0cnVlWUp3N3RGdWNaWWpSdjBlb2Vl?=
 =?utf-8?B?bm9PLzUrWlU2R0owTm4veHRhUGJxWGNLTW82b09UZ1Fwdlc4ZzRkQ1h2MVps?=
 =?utf-8?B?THFmL2NvUEN2ZXp2SFBiMDFsQk0ybUlrNEhJWEsrQnlZOVdrNGdQdSsyNmor?=
 =?utf-8?B?QklpZ3JtN2xWR0hJb0xhQ1BDekI1RUExT2FWa1pCd2dQWlArY0g4MEhhd0c2?=
 =?utf-8?B?YkExUk9aTnhTSnpOcUZRMFc5QWFHQlh0SHF1ZkRob1hTNGI0UldnZmMvbXB3?=
 =?utf-8?B?Nkh2SFdNa05lenZ4dVNKMkZhZlVTeG5OWE45aGdzT0IyQkMxQWs4L0NkKyt2?=
 =?utf-8?B?ZTJwOE9IRWNGNnlVVGRKSWppTmZiK2NqYytTckNwVDdDKzlYbmhWSTRRakRZ?=
 =?utf-8?Q?aVDFvc6+Teu1iUio0b?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: 
 dMv84CE16zGU2fwTYOLzFOZ2RPIuCGSl89UTXcUtwz3U8LhAAIkQG3snfl025Um3TGsxNXUIlChi89azNONii6GfhvLvyn3YjkmcpchAtFIgBR1ZoB7Fuje8tjWXhmnXo1OJ62bs5xe8FkSTM3BvHc9WjHncTrlDPjoL0URJGoRel9/jc3kqVexykvkGPtmJOL+R3JEUVzHbegkXPqdvl+wlYSMMMo3tYMAAs1xMyHdB6z/NWJm8hSpJ7bIwb9vqF1GDjc3fCSGoHbdbTeXA3yWAkdbPyn45SgT5+BYWolHn7iR8ayAEF6RC4OkopPYQ3/Na+uL8NkSJ15MM8mMeqA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 652caa13-2ef4-4a7d-85c8-08df513e0b89
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 13:05:03.2246
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 
 7q3Xbwo3PF8FlzNmx/HtJ1N0xMZgO21yhwuZ/bsf1WDZl0HNc3wZ1mHCP38Q6nLPugaj8wNjX9EcqYbzDyWprA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB992341
X-OriginatorOrg: intel.com
Message-ID-Hash: LQHBNDJC57IEIQPDHZZXKMRBQHQWR2WG
X-Message-ID-Hash: LQHBNDJC57IEIQPDHZZXKMRBQHQWR2WG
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LQHBNDJC57IEIQPDHZZXKMRBQHQWR2WG/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogVmlzaHJhbnRoIEFydW5r
dW1hciA8dmlzaHJhbnRoLmFrQGdtYWlsLmNvbT4NCj4gU2VudDogVGh1cnNkYXksIERlY2VtYmVy
IDMsIDIwMjYgNDoxNyBQTQ0KPiBUbzogYWxzYS1kZXZlbEBhbHNhLXByb2plY3Qub3JnDQo+IENj
OiBsaW51eC1zb3VuZEB2Z2VyLmtlcm5lbC5vcmc7IGJyb29uaWVAa2VybmVsLm9yZzsgcGllcnJl
LQ0KPiBsb3Vpcy5ib3NzYXJ0QGxpbnV4LmRldjsgeXVuZy1jaHVhbi5saWFvQGxpbnV4LmludGVs
LmNvbTsNCj4gc2h1bWluZ2ZAcmVhbHRlay5jb20NCj4gU3ViamVjdDogUmU6IFtCVUddIHNvZl9z
ZHc6IE1TSSBTdGVhbHRoIDE2IEFJKyBCM1dIIOKAlCBtaXNzaW5nIFNEQ0EgYm9hcmQNCj4gbWF0
Y2ggY2F1c2VzIDFhbXAgdG9wb2xvZ3kgc2VsZWN0aW9uIGFuZCBzaWxlbnQgaW50ZXJuYWwgc3Bl
YWtlcnMNCg0KWy4uLl0NCg0KPiAxLiBDb3VsZCBSZWFsdGVrIG9yIE1TSSBwcm92aWRlIHRoZSBE
U1AgZmlybXdhcmUsIGFuZCB0aGUgUkFFIHR1bmluZw0KPiAgICBmaWxlIGlmIG5lZWRlZCwgZm9y
IHRoaXMgYm9hcmQgaW4gbGludXgtZmlybXdhcmU/IEkgY2FuIHRlc3QNCj4gICAgY2FuZGlkYXRl
IGZpbGVzLg0KPiAyLiBJcyBhIG1hY2hpbmUtdGFibGUgZW50cnkgZm9yIHRoaXMgbGF5b3V0IChS
VDcxMyBvbiBsaW5rIDMsIHR3byBSVDEzMjANCj4gICAgb24gbGluayAyKSBhbHNvIG5lZWRlZCwg
b3Igd291bGQgdGhlIGdlbmVyaWMgU0RDQSBwYXRoIGJlIGNvcnJlY3Qgb25jZSB0aGUNCj4gICAg
ZmlybXdhcmUgaXMgcHJlc2VudD8NCg0KTm8sIG1hY2hpbmUtdGFibGUgZW50cnkgaXMgbm90IG5l
ZWRlZC4gVXNpbmcgU291bmRXaXJlIGRlZmF1bHQgbWFjaGluZQ0KZHJpdmVyIHdpdGggZnVuY3Rp
b24gdG9wb2xvZ2llcyBpcyBjb3JyZWN0IGZvciBQVEwuDQpBbmQgYWNjb3JkaW5nIHRvIHRoZSBh
bHNhLWluZ28sIHRoZSBmdW5jdGlvbiB0b3BvbG9naWVzIGFyZSBsb2FkZWQNCnBlcmZlY3RseS4N
Cg0KPiANCj4gVXBkYXRlZCBhbHNhLWluZm8uc2ggb3V0cHV0IChpbmNsdWRpbmcgdGhlIGtlcm5l
bCBsb2cpIGF0dGFjaGVkLg0KPiANCj4gVGhhbmtzLA0KPiBWaXNocmFudGgNCg==
