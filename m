Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B780606A31F
	for <alsa-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=CxsBMMRo;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LmVVBZCq
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 091156022E;
	Mon,  7 Dec 2026 14:34:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 091156022E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796650453;
	bh=IK4TsCpYDbzhXiq6POp27dLrH7pc2ddMBqCoSUVbTSo=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=CxsBMMRonel8ZjbuwMvzSIRqXg0Ap+jELMqToeV7B92jlAZDkb1JiNFXxp//nKG88
	 7A68F6LXYqOw+QLdQQZdQ/t5KMmVhqtTs2kna6Mq2Y3ZX7bIhYiD+9mmUAO/sOdoTA
	 MbObJvZMVVc/UDXq7mklsjaTMDH2myzgoIiys4/c=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C0963F80607; Mon,  7 Dec 2026 14:33:35 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 618FBF805FE;
	Mon,  7 Dec 2026 14:33:35 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1BC95F805A8; Mon,  7 Dec 2026 14:33:26 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1796650403;
	b=d9tIP28wz93SwCdduZArJcpSXpHzP1XxqG9UJgNDyGd+WsS+nHgfBFyBa5oBW18vDgk7
	 91du2Kfu8ZRBb9/tJGz/hb8FubjrbQxYsjWRXo/Mo0/Y2YCW3lelzQ6DQiqhWZGSNNomu
	 obhLZHOXcuutqTWXSaFmkQY8XG5Gu8dzQcD/fJ50o/jIJRCGvbBLPt4B8U1WFwSwwmqWy
	 rKiPUGGTd2whqla/Er+DpnURcWsRP2CH8u/qga9YEw7t4uTz/1SMFTHZPPJ/0GmlCTfss
	 UD5jhprGxpO9vyd5BEpkcOd/NLlEquazah1lg7bkeM+99CLh/3pjCwNe+JEeErr+PtA==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796650403;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=IK4TsCpYDbzhXiq6POp27dLrH7pc2ddMBqCoSUVbTSo=;
	b=hw28WKhJXYnDBEBPQe3AgiR6OOqGPPyrnoeROqcC3A8H5PX4aLQIBNIWbAlVCjoeLlBe
	 uGRhrGECQT4nPasrFN8jGPV17ag8RaA5T55cD8VTuVyAEWbSxh3AfJJ8q0O6YyrRI7nF3
	 np9n3SwYUuZnIGJB8z2i3O3S961lqB+iDT8xoMFVhGJY7tuWCyxKuYKqxiOt9Hfvl8KYQ
	 xm/ufUb0xgfcp6SB2O0MW6vswkTRjwUuk7IEeilEsHOU8Wdp4SH0lkZHoVN0r2WC40NzQ
	 SK6Bbh2cDX6NiWhI9ryv99X/WRqItF1IU6LPR/v9rM7UrzyQf5M7wf7BdVz40LpdDfg==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=LmVVBZCq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 184CEF800E4;
	Mon,  7 Dec 2026 14:33:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 184CEF800E4
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=LmVVBZCq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796650402; x=1828186402;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=HXRRUu5nadzAe+0Qn1AaLdgbAs9y4oDDxmtWbd6Naes=;
  b=LmVVBZCqKlQTf/x48aObm0mLdTdwwtEt+FKT+euG4TxH3KYDYMS4uq3y
   cLkeeskup/8CJjhiUodMfVS+0b3tEBdEjgSeYjQ5Wz4kXkB7OEzoy4UVQ
   z5INWpa6fMFLwETJzV0Tp45bspCaEgC0ijLx+4xGAdUHP/1qTQN8KN5X7
   DFwmVTgzfDOcfStNL3ncGpM9m3226OK60SD7OLcM9Jm7jO547Xr8wH3Ta
   15H6XsQk3iFIjh3gJTOetjzFi/IXdHLlah8XL/IwrbSoekSmgTVRTH0BY
   Z2U7p2U/scCTHqexdr4S4esK4i7aj4exFb4/rdS1u2kYoHeFraGiOqxGE
   w==;
X-CSE-ConnectionGUID: WU/4EO4VQZ6YoJkM+iPWuA==
X-CSE-MsgGUID: C9pis2vaRaWjWToXta4ufA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5582190"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400";
   d="scan'208";a="5582190"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 05:33:15 -0800
X-CSE-ConnectionGUID: MINrjTfaSt2HtYzhomQcmg==
X-CSE-MsgGUID: GXc27JSCSGe9Sz89uNqJvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400";
   d="scan'208";a="14614325"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 05:33:15 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 05:33:14 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 05:33:14 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.15) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 05:33:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BU9gIoWQZTsislZfeqRZ+vDR6w46rm3w0mwI0Dr8/xlhfF6lqyXhy7XaBRkG2Gh34Ex7luvzyMlAF/OG6MwEXXchG+GAXf+tClXEepRatGTD30KSTzw5eYq0SSfxHDWu5sg70KCGhqilJzPQwWN5wOV7rdjA5xZOonB7LcxFeguyVV6Ba+kKm2CvrnC91E8+bJK1s3uchIRvBlpirCGSf5i+3WnmrhPNZZJOvz293JQrBVYuRilaruItYnxXiMNNzeP2ZSSIj7SSbWILLIyVFhbxJ4OhbdY8bHsd07x+LiwKbiwhNGTHqwaixq05iaKWyoxHzJli8AbmWkdGFE9SrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HXRRUu5nadzAe+0Qn1AaLdgbAs9y4oDDxmtWbd6Naes=;
 b=LcAB+oEsTSdrz471cQTVEVdMcfm0DPZFdm0lv6v2HBjmfIHD8lZkpuX78CjZ6jeuJLPk4B2Ybban4u121DX84/z6FyOH8DXgSLwskVNAqcSaiivhTQm3vOXa7+/TdIWfj7RBnwjZNx+bcVQ3B1rlB+jT34v7XyyGu8n4VMO9fOi7C9Nbd4dXT+NV4TSgSuHINW9T06OtvrsnaPy6O3+NacFTb6sGMauwEV3A9paQBQX+iByuq08bAPGMToxhmj9mOOp8SXMv0fT2WKoT/0r9DBXxW1VKpIlG1sDC8/UoJ1au+ErmAdOoE2DDXDN5sCIx7+pFdv/3gFmUY805mp5uVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by LV2PR11MB880597.namprd11.prod.outlook.com (2603:10b6:408:3a9::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:33:06 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:33:06 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: David Fonfria <fonfria.david@gmail.com>, "alsa-devel@alsa-project.org"
	<alsa-devel@alsa-project.org>
CC: "sound-open-firmware@alsa-project.org"
	<sound-open-firmware@alsa-project.org>
Subject: RE: [BUG] sof_sdw: no internal speakers on ASUS ExpertBook B5605CAA
 (Panther Lake) from 7.3, TAS2783 reports part_id 0x0000
Thread-Topic: [BUG] sof_sdw: no internal speakers on ASUS ExpertBook B5605CAA
 (Panther Lake) from 7.3, TAS2783 reports part_id 0x0000
Thread-Index: AQHdhZMsXtuhBEckjUy34CmUEXb0w7dRk68g
Date: Mon, 7 Dec 2026 13:33:06 +0000
Message-ID: 
 <SJ2PR11MB84241DE2C402C08675959C10FF572@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <axTStG5AvgCTTcqJ@gmail.com>
In-Reply-To: <axTStG5AvgCTTcqJ@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|LV2PR11MB880597:EE_
x-ms-office365-filtering-correlation-id: a3567331-789d-45eb-3f55-08df5466a054
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: 
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|38070700021|56012099006|261028144727099003|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261102123227099003|11063799006|5023799004|6133799003|3023799007;
x-microsoft-antispam-message-info: 
 KTGSamE73GNNHavUtOxztPGdIpKsyf/4l+Xl4bRct6GMFfGHI2hhLi3JqFqzElVO+P1Wk9XhB+11e+MLQnCFfdOKb1uvAIQ/OPhq3hHwYrWWK8FQPfeY+fgg1ejAvYdXpQTDXwdM/qVTSjMhW8JRsTnlgssC/KJdqQAJyu2BBw+LVrM8pMAu4vO758LNByvYvNdUE9/ViUSOLmRtQJ87geDJeLYQUeGhjyc3Q7y4wIWfdTEFQHJjZLBlK55jGrIGP6Srvgt2tGYuMlDsr37aP258VJ0R/YTdoyJTVf6dn9LTPBMNTZETvEy8F5hmaL6k1+Yi1VljEbEsp2WKDy5gad16rXey81cAnKxWdqqYDTcnIRxWntXk0pbLG3wSlCg7eF1MckonVqYUiXWxVcsxWvsZ+4XKjSt4Mpnytjstl3WnuSy5ejsFv1GDoK4PLybHVMeyhAwRpg8MxkkmcWIpa3xKv97WDndnlnZL2TnwCd3r/E/bgNUshS2jNCE/OTRyTy2xiVL4XRhj3v0PEPkVHqxSPcROnraGPC8sUEmVr2h0gq7zUrbm7khlW8Ox2ARx/cNJdCJrkU6KgqXEqP6VqGquOWGVErtswtJYzNA3gb89bcUE0UJNNFAwf062kO4SbyLnuoq+G+uM0lMQ1sCwlGKqwujWT/bHkOiZ8knBXO1H3glCRgLTb+FWJyKBJlTPQjsdkScikPsHbO17MOSyM0MfhA9iU0DRI9b7m94lT68=
x-forefront-antispam-report: 
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(38070700021)(56012099006)(261028144727099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261102123227099003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: 
 =?iso-8859-1?Q?ld9BH1Hv9cbdKVseaf8LkzACeGx738ywf+uvRuPp5T6OhcU6cz/qJNrxFO?=
 =?iso-8859-1?Q?nXZFLmANfnMAOiKLcJGChLt4qfdDQ39HBHgtatb/jQuKVZ6LcguyQ2VhVD?=
 =?iso-8859-1?Q?KwD/VIq+fjyAh2qYkyH2U/Kf+hNxggsmoP7VUC1LYgqphYESGvjO6a8duq?=
 =?iso-8859-1?Q?IELppCrKJqqJie3oysQBmE2LnsFE9acOwLq6jy9rn1fplz6Fsd61sCB1m4?=
 =?iso-8859-1?Q?j+bIUY9CKKcyxtcVRqKAT2ZZSpOFTjE09Ea7u5tqLpURKIt2T8uhG0dyjP?=
 =?iso-8859-1?Q?0lXbBhT8WtCOH7v2OKgd1adCL+Pgi1UiGsMwEwtCYmxdMxA4IoYG03yI0L?=
 =?iso-8859-1?Q?K7bqd4XNaxIMSPXHlu05GHvDqCkiLLmN705vFHEOTI7tcJtj6iy0TDP5aE?=
 =?iso-8859-1?Q?VkVi9Twgd1dlHSQDf2OCCZg+fid5kRUPoLWJcvFQW8wLTI0GZv0kSrF9AD?=
 =?iso-8859-1?Q?Yool1/uQ8I3eGAjvMJAceuCAQOE9GRwND1H0U6q8GD1ssnnQ6mHPWnMIE/?=
 =?iso-8859-1?Q?L9xZzPyLNKHhnuE7tjQ4CHWuzpHt3hVcRrSBsctW1oelGMW2goNaFHpk/+?=
 =?iso-8859-1?Q?Uw1Nk3oTTbRvpSPz0HGpncV2iiS12wDaP4pOd9ER2L7RenLg521GU/d7zx?=
 =?iso-8859-1?Q?oZ+45P8R7LBnGMIgdTYrsN9OLoWXhMm1cOTSHFzaeCxplw1T9e7W7UmDz0?=
 =?iso-8859-1?Q?+e8MpfshGRk/02twLhJU0fMoEOgjKzxP5+Y9OCj22HS1Z3Y3ILSIibYo2t?=
 =?iso-8859-1?Q?6xutrIYD1ofiKExmneMYhUpTIhq/AYvlojxXlBqhK3DfTK7V09qOJAMTLJ?=
 =?iso-8859-1?Q?6vTVH6+XvBjZvFbD3YLgfUzO6WNbm+JcHddWKwfkAab9VVe0zZe30XLe6k?=
 =?iso-8859-1?Q?JThZaO20ruyJaqreUWMd3iIhIGKdFMETXU1MmErs9n8SLijTAQcAD0HQYS?=
 =?iso-8859-1?Q?cq0CjVNzoEiArfOQ4VYQQVyAjTShfGzVu/paTok+YPNAAZ88dQ/AJXQNjD?=
 =?iso-8859-1?Q?peJl+alIilhM30/sTFSjl5plt181QP5CmlegbQCD+tDSkiuJp3QvProHLp?=
 =?iso-8859-1?Q?eovRZG1Ohll7zfXdjVd4WXonj1hrS5QrPIul6yvLw79i0wb1EGDBaP8NQ0?=
 =?iso-8859-1?Q?LYQToRi7ujZCHkgDARe8fjSjzHYBiSx+nEjxOGkszQlvm+hXlAgtQ0vXDJ?=
 =?iso-8859-1?Q?MT9CNe6Pja0TR/1ynprIpLdl4XPBVqk+nimgm8dgrwlMS2UX0DHOXt9VnT?=
 =?iso-8859-1?Q?yn5BXg4Oj8OXPGrx8I8Kb0yY7UXf0dGsKIG6noefKgdb9fT0TT/uJVgsp5?=
 =?iso-8859-1?Q?zVV/287rJaumqHw9/q11dP8lDfcG2i48w09NS5+QXyFOGsd9ZE4khdbWJA?=
 =?iso-8859-1?Q?r2QzBywASagrhawvOwncDxuKs2TXt/fnRl42yuyPOsdEPELMTpaq7jXinP?=
 =?iso-8859-1?Q?qLYnnDsNAA236vD8sqDAGUMNtejUhoGcxEvYU1AIu9ZKQfYs7qjvmS96GY?=
 =?iso-8859-1?Q?rlmaFS61+nYJh5qZf9/JQtS9XwPawo0AiL2atYCqXkGmW8h8tbLMGepLJp?=
 =?iso-8859-1?Q?eIkqiA4IRCCnxy13bBXNm51a1trH5YBXV9C75rjCtrV3523IK3TjiypTg4?=
 =?iso-8859-1?Q?GK+m1BMhPT0KknaGpLb8xL+pxCPwSUsM4Rnd29iuAgWn0i8A7z69sbgjdA?=
 =?iso-8859-1?Q?O7a9Ozfa0+4Cx6/UMe9EDgB/aUVPEMvkuhQ+GPGPGo8ScSKTxRF1vnCCDF?=
 =?iso-8859-1?Q?TK1TMgDOhTGFqg7vgPLJFiyXFLRrrU932lwCjW0yrtVcBB?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: 
 DDcAM4s0aSu8H28WS4QNBieWA7VWylPuJOvyktiPX+bY5+1H9AxkLR99M3OxWz9M/h5wPgmD6sTm6C0QdY1CqvbDC7GPj69JddGmgRn6G5anGcjxvUfaU5ZMeenNzDJDXpyl7YpsyGtu1Y8ZwaQ2Wrw2qD94tAcedXrfFZs9Aj5sFWyEaPN1wBzTsddQczLUSYxG9KIQCQtXjkkdfHy7ns1aL39AIa0iHKaa7sjbKUKhgZn7+kum/NI3vyPgz1fCMcSvpyh+K0KCsUFQFi3+NoqO8yJE0ldZMkeIWEQc4jnYmVsRCTVqFBVK3PuStRCw9s2tPWP96oH44AmE3hxkGg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 
 a3567331-789d-45eb-3f55-08df5466a054
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 13:33:06.3076
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 
 P6fmQVgMLwKLZ2RdzS1HOh/4ENa0zReFEVmMgUZ10+PveBep49+nqxQMXJjFL8qTN8LeXQGG10YqTHLFFtriPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB880597
X-OriginatorOrg: intel.com
Message-ID-Hash: JS2U4AASJCG733C27D6P2EOIW34XOLSA
X-Message-ID-Hash: JS2U4AASJCG733C27D6P2EOIW34XOLSA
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/JS2U4AASJCG733C27D6P2EOIW34XOLSA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>



> -----Original Message-----
> From: David Fonfria <fonfria.david@gmail.com>
> Sent: Sunday, December 6, 2026 11:13 AM
> To: alsa-devel@alsa-project.org
> Cc: sound-open-firmware@alsa-project.org
> Subject: [BUG] sof_sdw: no internal speakers on ASUS ExpertBook B5605CAA
> (Panther Lake) from 7.3, TAS2783 reports part_id 0x0000
>=20
> Hi,
>=20
> Internal speakers stopped working on this ASUS ExpertBook B5605CAA (Panth=
er
> Lake) with 7.3.x. On 7.2.15 they work. The headphone jack and HDMI keep
> working either way; what disappears is the Speaker PCM, entirely.
>=20
> Hardware and software
>   ASUS EXPERTBOOK B5605CAA, board B5605CAA, BIOS B5605CAA.300
>   Intel Core Ultra Processors (Series 3), HD Audio 8086:e328,
>   driver sof-audio-pci-intel-ptl
>   SoundWire: link 1 =3D 2x TAS2783 (mfg 0x0102, part_id 0x0000, unique id=
s
>   0x9 and 0xc), link 3 =3D RT721 (0x025d:0x0721)
>   sof-firmware 2026.09.2, alsa-ucm-conf 1.2.16.1, linux-firmware 20261124
>   (Arch/Omarchy packages)
>=20
> Working, 7.2.15
>   sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 0: intel/sof-ipc=
4-tplg/sof-
> sdca-1amp-id2.tplg
>   sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 1: intel/sof-ipc=
4-tplg/sof-
> sdca-jack-id0.tplg
>   sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 2: intel/sof-ipc=
4-tplg/sof-
> sdca-mic-id4.tplg
>   sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 3: intel/sof-ipc=
4-tplg/sof-
> hdmi-pcm5-id5.tplg
>   -> Speaker PCM and speaker controls present, audio plays on the interna=
l
>   speakers.
>=20
> Broken, 7.3.6
>   sof-audio-pci-intel-ptl 0000:00:1f.3: No SoundWire machine driver found=
 for the
> ACPI-reported configuration:
>   sof-audio-pci-intel-ptl 0000:00:1f.3: link 1 mfg_id 0x0102 part_id 0x00=
00 version
> 0x3
>   sof-audio-pci-intel-ptl 0000:00:1f.3: link 1 mfg_id 0x0102 part_id 0x00=
00 version
> 0x3
>   sof-audio-pci-intel-ptl 0000:00:1f.3: link 3 mfg_id 0x025d part_id 0x07=
21 version
> 0x3
>   sof-audio-pci-intel-ptl 0000:00:1f.3: Use SoundWire default machine dri=
ver with
> function topologies
>   sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 0: intel/sof-ipc=
4-tplg/sof-
> sdca-jack-id0.tplg
>   sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 1: intel/sof-ipc=
4-tplg/sof-
> sdca-mic-id4.tplg
>   sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 2: intel/sof-ipc=
4-tplg/sof-
> hdmi-pcm5-id5.tplg
>=20
> On 7.3.6 aplay -l lists only "Jack Out", "Deepbuffer Jack Out" and HDMI1-=
3,
> and "amixer -c 0 scontrols | grep -i speaker" returns nothing, so there i=
s no
> speaker PCM and no speaker kcontrol to route to. Both TAS2783 instances d=
o
> show up as "Attached" under /sys/bus/soundwire/devices, but with part_id
> 0x0000, which looks like they are being dropped before the machine driver
> match and then the fallback function topologies have no amplifier at all.
>=20
> Question: does this board need its own DMI quirk in sof_sdw.c, or is the
> part_id 0x0000 enumeration of the TAS2783 something that should be handle=
d
> generically? I can test patches on this machine and provide full dmesg,
> acpidump or alsa-info output.

This looks like a known issue with TAS2783 on Panther Lake laptops.
Several reports share the same symptoms, including one on a very
similar ASUS ExpertBook (P5605CAA, 2x TAS2783 on link 1 + RT721 on
link 3):

  https://github.com/thesofproject/linux/issues/6066
  https://github.com/thesofproject/linux/issues/5981
  https://github.com/thesofproject/linux/issues/5982
  https://github.com/thesofproject/linux/issues/5965

In those cases the BIOS DisCo properties of the TAS2783 declare the
SDCA Function Topology control (mipi-sdca-control-0x5-subproperties)
without a "mipi-sdca-control-dc-value". The kernel then cannot
determine the function type and logs:

  function type only supported as DisCo constant

As a result no SmartAmp function is registered for the amplifiers,
the amplifier endpoint is skipped, and the 1amp topology is never
loaded. The proper fix is in the BIOS, as described in:

  https://github.com/thesofproject/linux/issues/5760

On the HP OmniBook X Flip 14, for example, a BIOS update fixed it
with no kernel change needed.

Could you check whether you see that message on both kernels?

  dmesg | grep -i "DisCo constant\|SDCA function"

What I can't explain yet is why 7.2.15 works for you, since the
relevant code did not change between 7.2.15 and 7.3.6. Was the BIOS
the same for both boots, and are both kernels stock Arch kernels
without extra patches? If the message only shows up on 7.3.6, please
share the complete dmesg from both kernels.

>=20
> I'm not subscribed to the list, please Cc me on replies.
>=20
> Thanks,
> David Fonfr=EDa
