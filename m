Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD81606A323
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=oGF3MY72;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I19kwZCk
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 395E6601F7;
	Thu, 17 Dec 2026 16:10:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 395E6601F7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797520241;
	bh=sHrX3rCaViXRqX3zmE88C34SqDCvRvy1Bnch9HehtMQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=oGF3MY72BOfGU0oN+bHVl2x94PWPJbhMWA0JBy4skwBc8363Aq1AnNGSb3Sux5eUe
	 pofI5Nte2NLhpJiDEpEN4EcU6zojsZZibQ2MURzrMzIjitcVMBm9ZmO+EyMRiZg1Cm
	 PgWbUNv5f4VTL51Lv73xm1FIuBfICIDVkKwznBUs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D59D5F80611; Thu, 17 Dec 2026 16:10:07 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8EDCEF80611;
	Thu, 17 Dec 2026 16:10:07 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 575A2F805A8; Thu, 17 Dec 2026 16:10:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797520201;
	b=i9vDtY/DOf1q+zHNr5SErGF5pE6g9pQzdqPc7PtccwA113qfR+PUdEkTFMd06HSVuwJF
	 X1JlJ7KPmGKBc+JHyE7zfL+HDS0MMYQTsVDkmPfW6Ua6FBxzVXyOvU5gsRa7i+U0iR0e8
	 +x7FmcreL3s/WjmKZSDX6Bw9Oo7oB/RQrCp+IzfxtdgvYKVLWpfBHVe1059EdIRsZnZCf
	 JGtJcgskjFL8qFctuEqJ8W3jJV48ldJ5GKkEghEDo1U49rqerAPSGECjQRQct1yNPeWNt
	 N/LQElj0scjdmcah4YrVLIlwA9riC04XlB/fyjQ4KkX5HNmiy7XYs4DBhVfzmWuA9nw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797520201;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=sHrX3rCaViXRqX3zmE88C34SqDCvRvy1Bnch9HehtMQ=;
	b=GlhAUs+nhxNI8tPQeWrWH7I0iABIDeklsqVZ/yqwrWcCBmVlNcvZD0gP+hb5WiI4NcM2
	 VtyQaZ8uNE5sZYgE187rvYbONNgthDMCiYIDgKD95mSBEHpUU5DVWbdhFdIrsEdnKe0TZ
	 SdAABKgYTcspUVPOFQ7I6VUeyewaH9rxQaor6HDOEbxZ7Lz9oWa5SLgvsYdqGCCZbHsQm
	 1Elko/hCkdgyYqJaUnDDtVHki+hwrBbxgN/232JcWN6DNeJukHPxqFy8k/HGP8tf/LN59
	 NO55fuZmAYNiDykX56ix4lXIdoxeORmOpdPqvY6/GzQynVR5bjK8gRM/PQehwDd4v0Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=I19kwZCk;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C72C6F80518
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 16:09:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C72C6F80518
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=I19kwZCk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797520202; x=1829056202;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=xHE9ne1SvSU898BPnF4JzP10eolo5DJMoPCayKrHTbo=;
  b=I19kwZCkwH7Rm/7SykP5kkOAcoGOrr+MuzygO8xK1qN8kRMVFoaK2x4q
   VSCCgB34Tsj0CgLcumfb1otntcRTfhD10YURoiRiJUaxaqzRYuejXRuok
   qsDJ4qmQnAyn42h6joFzuDL63QfV2NWQoitqMpSCF/717Sp0ert2QwmMs
   3aK5C3nu2KveXN6cB8bcnd5A5SGi3vsJmeaPvZGMV9D58zl2CYVsMqTpA
   Sf/78vFMRMcnoSlbPrN+5fYjPnSZpWPGNuGPU2GRl3oQgqgh68MkGoe9m
   8z/OMlvLuuiAs2PgZKKNXN9wlqHFZMJ+Y1fHsrLzUMILY3Z6PVxvie2U9
   w==;
X-CSE-ConnectionGUID: PU8F6c+/RAawL/LuXg1T9A==
X-CSE-MsgGUID: 9bGOTfCyRyiUF/ia2oHpuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6571401"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400";
   d="scan'208";a="6571401"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:09:50 -0800
X-CSE-ConnectionGUID: baTzXhUlQNuPTVzHWBarDQ==
X-CSE-MsgGUID: ro/FEchvTnWVVK4yoBg0HA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400";
   d="scan'208";a="19355270"
Received: from inaky-mobl1.amr.corp.intel.com (HELO [10.245.245.166])
 ([10.245.245.166])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:09:49 -0800
Message-ID: <e0f50d01-573a-4e77-a75e-f6bc281442f0@linux.intel.com>
Date: Thu, 17 Dec 2026 17:09:50 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: ASoC: Intel: soc-acpi-intel-lnl-match: Lenovo Yoga Slim 7 14ILL11
 (83R0) matches RT711 machine instead of CS42L43 - no speakers
To: Charles Keepax <ckeepax@opensource.cirrus.com>, mscardovi95@gmail.com
Cc: alsa-devel@alsa-project.org
References: 
 <CA+BmzhHabT-s1OO=5rew8c0oyw6LOa=MmsNpiKaUGXZy4eqBFg@mail.gmail.com>
 <ayP6US9oi52O6Mqn@opensource.cirrus.com>
From: =?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>
Content-Language: en-US
In-Reply-To: <ayP6US9oi52O6Mqn@opensource.cirrus.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: IEYWY4D5PWGKTWP4OIIPSAWQ35KLSORS
X-Message-ID-Hash: IEYWY4D5PWGKTWP4OIIPSAWQ35KLSORS
X-MailFrom: peter.ujfalusi@linux.intel.com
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/IEYWY4D5PWGKTWP4OIIPSAWQ35KLSORS/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>



On 17/12/2026 17:05, Charles Keepax wrote:
> On Sun, Dec 13, 2026 at 04:38:15AM -0500, mscardovi95@gmail.com wrote:
>> Hi,
>>
>> on a Lenovo Yoga Slim 7 14ILL11 (machine type 83R0, board LNVNB161216,
>> Lunar Lake, Core Ultra 7 266V) internal speakers do not work on Linux.
>> The machine officially ships with a Cirrus Logic CS42L43 codec
>> (Lenovo PSREF: "Audio Chip: SoundWire, Cirrus Logic CS42L43 codec",
>> 4 speakers with Smart Amplifier), plus two CS35L56 amplifiers on SPI
>> (sidecar/bridge configuration, audio fed from the CS42L43).
> 
> This should already by fixed by this patch:
> 
>  e0cb731652a1bebf962086f17d1b7c9d060cb7d6
>  soundwire: dmi-quirks: Disable ghost rt711 on Lenovo Yoga Slim 7

other Yoga Slim 7 variants:
https://github.com/thesofproject/linux/pull/6103

> Although I don't think it has made it to v7.3.8.
> 
> Thanks,
> Charles

-- 
Péter

