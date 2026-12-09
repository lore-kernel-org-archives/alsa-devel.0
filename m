Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C50606A31D
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Ubs44bAk;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YHhBZM3v
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 90EF0601EB;
	Wed,  9 Dec 2026 03:46:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 90EF0601EB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796784383;
	bh=KZWYAFqJjvJZnCw7kOYL57dtWihcxw+f99adaNGV6Rw=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Ubs44bAk2HQt77AVHjteAhsnOjuaF9Vghvy4e8R/tvsGoRGp5GhekHc9dW1Xhjbzz
	 IMhptKHEtqZue415O9FP/WawjYB9uswtJwUpQjaFg/yZWCVQNihpCjgv4YYs6cOCTo
	 pUSWZjFAn+zF2SXYj1gTQNVROXncwkxjinpvY9TA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5CA85F8060E; Wed,  9 Dec 2026 03:45:50 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 66957F805FE;
	Wed,  9 Dec 2026 03:45:50 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 906E1F80518; Wed,  9 Dec 2026 03:45:41 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796784338;
	b=cSyKe8ibPi+ERDH3bWaBVEkMBdnHsT3muY4X1A4EIWeWw3T0JhxZYDQ5XYnjh0BTKJu8
	 u0edubCDSNDKxVhpvg1E2ISKuM3yZvuflQhDwkkPuYlUcyYoQH5X1+Ie8ESFxDfvXK+Kn
	 BMY9zNIbhpPFmE1VW+9mWma8k6S2aTKHmCCshbspR7roLOwlTw815aNTKFWpJCoU5gYMy
	 zGhuEebTkh+cTPMgUmvTm7FXJCOTH6izlBgagqbPokbTiDgZqrFljfJr4qHW2iKm/D+Jf
	 WKduz2aaeOVVPacbDMgza/uSfaki7u5nu4NoRm558jgdLyaiZ465xNZvcZjAZzBQmeQ==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796784338;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=KZWYAFqJjvJZnCw7kOYL57dtWihcxw+f99adaNGV6Rw=;
	b=lDcLNtPKFJ3tEMaip7IHStYXLbctGVibsy3IeOvw1olY4sfSepdXFpnYDfK9lHR0QKTk
	 DNVlSFEWokcYTCwnU/SlJLm9S0VoeoKID7QckT9o+NbR3cFbZZjDUhqBfyCloK9mnEss5
	 xPB4gxe5fbtYDQlic/PAWOA+/6DngcoN+0BdnPMf4I9t4g0K7gpB3FyBGwWlmgp4YYfYN
	 XgTdcpE+deXmpu/DJNe6pyr6Rt85pXbSO5tIyackOdk1WHIfLgNvjhiTetNeS8yRArgrx
	 sz9c8TyRvVGr0xRjadx7Do1FQJ2T5t4vEosuJJuZK3+vL/QChubBPmpkHqS5AfnDiYw==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=YHhBZM3v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8BB72F8026D;
	Wed,  9 Dec 2026 03:45:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8BB72F8026D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=YHhBZM3v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796784340; x=1828320340;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=KZWYAFqJjvJZnCw7kOYL57dtWihcxw+f99adaNGV6Rw=;
  b=YHhBZM3v1h9fDla7/njgUdmcxHNTba12zwI4jvVtXiAWt4KuKVXwVSGO
   Px3lQWfjfryLuoDFF8lJiW3eZxUSWcwT4FaV8ntVTCoSkDYeAvFUUujBX
   Tk0WH1zGbvzo2kWsIEbJpaRXJVXyI48wDeC/MrfWtZtIRKjjg/xOVt2QX
   S1lSl6lFw1kpQSGT1KaLAZAu8nJekZO/XrUs9VX9dfwKYAZZnQssuJBKt
   hapEmXmpYOAlmL7VXBtzwSZCoOpncnqRlMqrXw72mfmAjRol7QdGv3or1
   35n9iIXis0zKY4OEHFuA3DYDfci8sxhZEkRRXxUyg8cp9WXqs52CGPdbj
   Q==;
X-CSE-ConnectionGUID: sMYg2YROSGy+P53HZZX+5A==
X-CSE-MsgGUID: OhqJbJ5ETwS5dSUwDSoGAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5669386"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400";
   d="scan'208";a="5669386"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 18:45:34 -0800
X-CSE-ConnectionGUID: KWsEjtFKQrOfvyc8WoLGVA==
X-CSE-MsgGUID: S3Q7VrbZTeicRcbaMDsS0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400";
   d="scan'208";a="15045407"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 18:45:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 18:45:31 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 18:45:31 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.29) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 18:45:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nxLODR7Qr8XflZqIt1FxZ7YaG9/j/ti/l/OJA0YwZd6AjhUV9+IZXiQGaDt5ZifpkbLYGqyT2S1xGR36Zyu7xiVnf+AyFmws929gTXGHFrW/7jcdA/7NEmOh7VYadZpKSGbiKsyhpXKimNSxwWKC1nO1vd/LVWXGg2bGPg7MzYkSe7lEeJK4bYhQ/MrjwUHJgG2QiLL0fKtuxuRcSLShupLYO5M/+kD2Onvln48mfSs15plOwUJ4IVo829tyWN9RBb31bOxO5+zt/GiXdeACMTi3V0HYiYQLWNMtpJp2DG8nqdNVHh8EXnYqHGN2uv+HdhdQnrwUpsXy47BVsRpb3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KZWYAFqJjvJZnCw7kOYL57dtWihcxw+f99adaNGV6Rw=;
 b=UikD4l1WZTU6JQAJB0egbm5/Q9oTcNBvf7yjDHpUUlSlGOkBBQzzaYnPu0LnjThMGeiZY4IiDrMzf73AE+58yn0txZ5t2WXBSQcDay71xRp35/PtjuwfAv0lqg2lbTjSKjym1ep697NReJtFaBPWkyFbCNiJs6lAEmZucifJ7uC/6mgY3mHRImifPm4Q48Z5sMvQkwcRIk3P2PU6O1p4yn19c5vSkmP9erT00k/gGqTCQmoZlr3pxVvRaLq0Fv+Fac0nJbzCw5c3et+mrH4HAF64AJBP/6q2WLxh0YKU6SD3Ina0fTgAFcPRTjoSvPL3Q+RCe86pDEwnFAq3+R5BEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by DSVPR11MB9889.namprd11.prod.outlook.com (2603:10b6:8:45d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 02:45:22 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 02:45:22 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: David Fonfria <fonfria.david@gmail.com>, "alsa-devel@alsa-project.org"
	<alsa-devel@alsa-project.org>
CC: "sound-open-firmware@alsa-project.org"
	<sound-open-firmware@alsa-project.org>, "Holalu Yogendra, Niranjan"
	<niranjan.hy@ti.com>
Subject: RE: [BUG] sof_sdw: no internal speakers on ASUS ExpertBook B5605CAA
 (Panther Lake) from 7.3, TAS2783 reports part_id 0x0000
Thread-Topic: [BUG] sof_sdw: no internal speakers on ASUS ExpertBook B5605CAA
 (Panther Lake) from 7.3, TAS2783 reports part_id 0x0000
Thread-Index: AQHdhZMsXtuhBEckjUy34CmUEXb0w7dRk68ggACEtYCAAGtX8IAAwmIAgAC8n7A=
Date: Wed, 9 Dec 2026 02:45:22 +0000
Message-ID: 
 <SJ2PR11MB8424EC48FABF9746F4F5A9BCFF552@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <axTStG5AvgCTTcqJ@gmail.com>
 <SJ2PR11MB84241DE2C402C08675959C10FF572@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <6b1724c6.a2c876c7.11bc6a.087d@mx.google.com>
 <SJ2PR11MB842428981C9004763CE9C52FFF562@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <6b1821e2.42732cde.3ca241.ad28@mx.google.com>
In-Reply-To: <6b1821e2.42732cde.3ca241.ad28@mx.google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|DSVPR11MB9889:EE_
x-ms-office365-filtering-correlation-id: c6975969-93ab-4e55-a363-08df559e788d
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: 
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|5023799004|6133799003|18002099003|22082099003|260925021311599003|260925022911599003|260925021911599003|10067099003|56012099006|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261022075727099003|261026140227099003|261021123027099003|261102123227099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: 
 7fYjnQeDeJ9Ta8AzN5dw53cVM7lKhALOa3hbiEYKNO2iGsNz048ZwYq33y1y5J8kZrf+c6a/SI3dfiNxI1FxQYJAkRaHTScMmHFhMOrdcQEt5RaXvVPYSzCmak/4MsL/zSCP/9x4jPdQQy9lnRyiKgsgDgXhPurPBUZR+K9lM6h/Ct0XkrzM76xAuR3XKSmeHmsaVmfF8VuFBAPfi5zwvSnJZP+WTSA2u01W34VPp3KXkHPficidRW9vHlOcQ2tXz3ErtipzRkSQI3WQWJRCDYuZPD7/eu8VUuuLnPXZ+1stVsQ3+6hYUVMqV3EroggMTbMWuu3Y7m88DuAOkhrlyp/0a6NzFylPWytMVZ1MOXIzGimUu2gjCG8nQNEj8ysDEVPGO0VrW4l/x/y8ZRMELnAMkMz+xSgeCRLoJczIsfjt+m31PVG7BPMb//ppkXtIURKN6cAX0+hqdaEqeWefI67YmVQXdMvGY5Hvgv+TTV4uNmw/Zjllby+b7s8Lgfm2ujicVtVKtQGZZ9PXJpdGkivv2+gQHFH+xi5yTTLFGZ9NQ1wVXlq1vwcw8LlhGag0L5D0WFjAOUDHrs9eSc/NQgUBohOI6K7Eu9E9Hh0HVdHTHZXyS6RtCDkVQ1cvAm6ZoDub4RH22ZgBARVPgRRdImpCCePDD9KH+myOUOwkovhgJyTTP99yVEhZXX9k4NJQOqTr7wPD3sP1yjWhatN1jzyfsum4t/2ZXiZMJHQHxAs=
x-forefront-antispam-report: 
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(5023799004)(6133799003)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026140227099003)(261021123027099003)(261102123227099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: 
 =?us-ascii?Q?0iuJXVApTXk8J7Q3rq1/JKJORpp0uZgfMyn0jhYzDyrRVuLe9T5EDfbf6PPe?=
 =?us-ascii?Q?ZLyzjHn4dCi876gUW8P8ueIH89Xf0aHtTiSxAL2hXjMo2Q0NjopMscrgTb5Q?=
 =?us-ascii?Q?1GNPpNybEPz7gKDZOhqAiFgotoaTSC/xwRoADdSDEJCqxsd245VZtAYy9TKh?=
 =?us-ascii?Q?AVag9vRI6eWNYHjjO0+aKZCEIfaskOZ29kmRo6YPfXcZN6rxWay3vBfp5iZJ?=
 =?us-ascii?Q?EDXYueNzRgPSV2lZfi5YgCG+g+SddPlMTrjbOtP+IFIkgl0zkSdevcQqwyiU?=
 =?us-ascii?Q?tZfXn9HwIqgwPCpJSNn4a1yAYwcsmYsSILTYCcUqVCvrg4kq/mjz3gSQL2E6?=
 =?us-ascii?Q?o70qFDenIGyyDPRQuySGI+JLItGbu2loWx8AQxQnwVx5zELDRFzeiEDuwmkD?=
 =?us-ascii?Q?pTMT1ylWRY4OxrYa5BxOFKwt6BsN7v3hLOII1SWNGN0JQTRR69Te6/3NPdPg?=
 =?us-ascii?Q?a91Eoa5iAbPZMLixnyJpz27ny16R+1LjkBhqLtp1pUtsfo+ArWA//N/ktkqd?=
 =?us-ascii?Q?aan8lRx5gsvERPpH7QUhMXrfQZVGkXhLNAqTh+xKM4vnVL6O6Uede56keSPm?=
 =?us-ascii?Q?OVczj3dZg8xt2pQFTPpQRWuRbrWdhE3eLzz1ofRbp1z+vY8uggXm3K/IRh+Y?=
 =?us-ascii?Q?XT/QfkrUMVbs/IshCQQEjMBnwiGSXrQ5XbSxL/DEBkJYAldnhqoP85qjKZHl?=
 =?us-ascii?Q?Zk6PJ9pBL1t+PwWnA+EwMmgRsw7Shs9/OCO4/mxBb+wxK10qxwKvljUQK8s7?=
 =?us-ascii?Q?DWp4gxTbtBuRpDjlKYB2dwyD4N68XV391Y5G0rHlkQaw0dxtVJkZJinCHiC2?=
 =?us-ascii?Q?crUL1pJ43XHJ1Hr6XrwCTEoDlFLhaN9w6uq07hFwP/SFhM0j425kty4BKxU9?=
 =?us-ascii?Q?mdIj0E+yLGME12wkhJc/mtrXH8VPxVHYKi4kUp0PtbWZK3xzKOIB57ELVOsB?=
 =?us-ascii?Q?ZmRAJqcDpimLyNqhMZN+1zffvpKyOFsoI7xA4G9U8JwRUTbTz8KCtf8OA9s2?=
 =?us-ascii?Q?2gvUOn+MEQrSpP1sL/PZheYceOTe0Ow6GXX8nF8K8Ft5w/zawr6Wv+ZKqUE7?=
 =?us-ascii?Q?4ktA3RQfuPBg365A4Ot/1ujlthTesm/zNDASy2rTN6lIjsNhWmBGlPotLDFc?=
 =?us-ascii?Q?NfMUgZTmjSBe+D3pvhEzrvmv1V0L+MU2fgllACSdWL+2mgvA9W2RCR8gwihf?=
 =?us-ascii?Q?+DE8b6ZP757VtoC9NjYElT8f9F5x97rW1G2hSdPQY+zbaqAq3UX2xoZPc/4k?=
 =?us-ascii?Q?7er/sz8Kr6plugqDEbDYGOsoR99CDLE4sAp71kLAz8zAgHuZ11E8up5pgDeS?=
 =?us-ascii?Q?4pf72NabKtjJH9ZzHZ4wiy2rzT3Lu8pIzmTpNq32Bvm8QPjmHYdHi///pzCG?=
 =?us-ascii?Q?jDQDWP+IpbuymVIL7QA2zsrNbnk070cUXuak3sUanzDABacXMozPc2xIlqd1?=
 =?us-ascii?Q?OMY85g4mg4ry9zxWJtGhOrQvv7MxkEjh9VWjiOtWMZAs5NNXN6q/zsDTRu0/?=
 =?us-ascii?Q?ps9Dj+rqDq+llJHQBBocce8JPCLPuLWD0egxQ1hJeuA1BMc/j+vicJa7BtdF?=
 =?us-ascii?Q?b6HibipXdHIJmvfKEfoXgDciCAeU4w+SjZs6dh1/tR080XTzTDiIhYrKFHTO?=
 =?us-ascii?Q?2I329E4mjOAZZMWABsK5Chqq6HwuPoNhdFwEVgqOneuAKhuPQPwc3Iz9cV7U?=
 =?us-ascii?Q?liSdkbMxU5uf9dfz/mEn4VNfnUB3XzmmMrRBQ0k/KHPn1W8A?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: 
 cgnAxfYkzmY1AwxuQKgLA0tIaTYUeFuRQn9V/BosNcUDCLmzgVBy8QaxslytNE5ndb/As6lPJgqkieQ37eRnOoBiXL87onHJxbvoFsOOAVb6oGFeVrOseDEJf994EbducAUWT2aCOplFlFNBOUgW4ZNUUA4RvMM4WO4SmBRhCVBZOhKgSBpPrB3g04RyjrCBunUak/Pws3uvC+V6TkOAWgJ24XhiB00inuFsrgCCCP9xm5RyO+Edh9LDYiKbOnplG8LCEMcts9W1Tah6CmgeJBciHMr3xqwsAI8VSq8H+V8QF4jWCEsjLdjH1tzCfnWbZxAn89F1PWITnfMiv+vqjA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 c6975969-93ab-4e55-a363-08df559e788d
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 02:45:22.5226
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 
 mRgj0bngmI67iBzSfJoLYmBavX3l7wvH5CwoE7g/GpECO7a74+X1dx3+r8j2LzBAk5ljUIL7ZbrSn4Ce6+NO/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9889
X-OriginatorOrg: intel.com
Message-ID-Hash: 2E2LFTKJPQEUA46NTLTYG2I4HVVOMFL7
X-Message-ID-Hash: 2E2LFTKJPQEUA46NTLTYG2I4HVVOMFL7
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2E2LFTKJPQEUA46NTLTYG2I4HVVOMFL7/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi David,

Thanks for tracking this down, and for the logs and the acpidump.

This confirms what we suspected. Your speakers worked because of the
machine match entry in your locally built snd_soc_acpi_intel_match.
With a matching entry, the default SoundWire machine driver path is
not taken, so the driver never checks whether the amplifier endpoint
is present in the SDCA DisCo table. When the Omarchy update removed
that module, the default machine driver found no SmartAmp function
for the TAS2783 (because of the missing dc-value) and dropped the
amplifier endpoint.

For upstream, I would recommend the DMI quirk approach based on
#6057 rather than adding a machine match entry. A match entry only
fixes the machine driver side. The TAS2783 codec driver also needs
the SmartAmp SDCA function: in tas2783_sdw_probe() it looks for that
function and parses it, and at init time it writes the
initialization values from the BIOS DisCo table with
sdca_regmap_write_init(). Without the function, the driver falls
back to a generic built-in init sequence instead of the
board-specific values.

Thanks,
Bard

> -----Original Message-----
> From: David Fonfria <fonfria.david@gmail.com>
> Sent: Tuesday, December 8, 2026 11:27 PM
> To: alsa-devel@alsa-project.org
> Cc: Liao, Bard <bard.liao@intel.com>; sound-open-firmware@alsa-project.or=
g
> Subject: RE: [BUG] sof_sdw: no internal speakers on ASUS ExpertBook
> B5605CAA (Panther Lake) from 7.3, TAS2783 reports part_id 0x0000
>=20
> Hi Bard,
>=20
> The match is not in the kernel. It comes from an out-of-tree
> snd_soc_acpi_intel_match built on this machine on Dec 2 from the stock
> 7.2.15
> sources, with soc-acpi-intel-ptl-match.c changed to add a link_mask
> BIT(1) | BIT(3) entry: the two TAS2783 (adr 0x00013c0102000001,
> 0x0001390102000001) and the RT721 on link 3 (0x000330025d072101),
> with
> sof-ptl-dummy.tplg and get_function_tplg_files. It lives in
> /lib/modules/7.2.15-4-omarchy/updates/ and depmod picks it over the in-
> tree
> one, srcversion 4E85A63C4ED593524E681CB against
> 592D2666F460DB90671721B.
> Omarchy's patch set adds no entry for this board; load what the distro sh=
ips
> and every boot of mine says "No SoundWire machine driver found". Nothing
> from
> #5986 is in it.
>=20
> That module is the whole difference in the 11 boots I have logs for. The
> "out-of-tree module taints kernel" line is in the five good ones and in n=
one of
> the six bad ones. The Dec 6 update to Omarchy 4.6 deleted
> /usr/lib/modules/7.2.15-4-omarchy (the snapshot of that state keeps only
> 7.3.6-11-omarchy), so updates/ went with it. The initramfs never carried =
a
> copy and the UCM file for the amps survived, so neither is what changed.
>=20
> I have to correct my last mail: the "part_id 0x0000" lines only show up o=
n the
> no-match path, so I have no ACPI value from the good boots at all. The
> acpidump
> shows _ADR is static, SWD1 0x00013C0102000001 and SWD2
> 0x0001390102000001.
>=20
> Rest of your list: cmdline has nothing sound related, same for modprobe.d
> (hid_apple, usbcore autosuspend, btusb, nvidia, bonding/dummy/ifb). This
> machine boots UKIs, so there is no initramfs-linux*.img,
> and the .initrd has no snd_soc_acpi_intel_match in it. In the acpidump, c=
ontrol
> 0x05 (Function Topology) of both TAS2783 carries only access-layer and
> access-mode, no dc-value, while the other controls do have dc-values.
>=20
> dmesg of a good and a bad boot on the same 7.2.15-4 build, gzipped. Do yo=
u
> want the machine table entry as a patch for review, the #6057 DMI quirk f=
or
> this board, or both?
>=20
> Thanks,
> David Fonfria
