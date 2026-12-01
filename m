Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3A4606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mJn5+yPO;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LcM9J2Ih
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 67EA960747;
	Wed,  2 Dec 2026 12:04:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 67EA960747
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209451;
	bh=jRyggntV3DML1K+KQIoLTZm+C3qtB9S14Swi8J04/ng=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=mJn5+yPOuYzYwAnwvZo+3U49Ano8IYPKmIEIe7AoNp6LHj2Bh4wjUeEGmg5oBqiam
	 yPtDFiR1cMxhAaCKT63MyinybBN9DBwBfY7vdg89E9XfbipRI5qfUidEKJShF0eJjQ
	 vThC9Y6reqTSaIqWIpBJ5eclhS6z4dzUnzjmcgf8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7FF89F89F55; Wed,  2 Dec 2026 11:41:56 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 96E64F80652;
	Wed,  2 Dec 2026 11:41:55 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 383DAF80537; Tue,  1 Dec 2026 18:31:23 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=95.215.58.90
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796146282;
	b=kfcIPiOIJ9P4foXyXoMsl+T8S+77yOlmEsCj9yzZbuyzdzO5WhkgzfD/QuLp4JynQoOs
	 Vzxq/Y+UjqI4qLDx5KeEAGEuOGdiLhkYrFOgqC0jxSte4eCWnRgvKWT+MH4VibxVtkQzx
	 pYpB4FKtdjJVAjJ5ztvoEzHsmSi+hlDe4cSwz04trx2d/YKb1B1Z9tIFIuL/oyI3ub7EU
	 mEFIJ+jzyTKDKem+BC1WEWt01E7rcij6S14xmJ3bV2l3SNM0PU6nkBriYyZEk6f+hSRS7
	 oC1qbBegHhZf5+0Js5RcAGR79qCpvCh/ndcl4EW6XOn0AwmTk0WtcKEwVjbgFWG26Lg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796146282;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=jRyggntV3DML1K+KQIoLTZm+C3qtB9S14Swi8J04/ng=;
	b=JDX9I1aW5XjXXn5a7UgwyApi7yG41+qUGMsNC20FShlSIacDLleq6cwe3aq7s9Sp/hXA
	 rhi+0KKDbwX3lcuS8SplKz/zcq90EHcbG2hjvpr8QxtN32UXRttmYFDMyDdOvX62sjtzR
	 8MqyxZCGU6gpyiabwvZLDaT2flAOu7LbTdkq1et1yKUQ15Wu/a+6y4UdiDI5IZ+uPLwkh
	 tDKVVpQUe95szSCWqPys7XKQEKcmIqNYrzf3Yn5wQoEzYJ3Pg4VcaR5YXFEf4S5J4F6WO
	 vEPWncNoLUXVi97YVzeieKLYZH7Rhq+6iJE047pIvbpRl2ykC1AaumpvhkyRZ7KObuA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=LcM9J2Ih;
	arc=none smtp.remote-ip=95.215.58.90
Received: from mta1.migadu.com (out-90.mta1.migadu.com [95.215.58.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 20778F8012A
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 18:31:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 20778F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=LcM9J2Ih
X-Envelope-To: alsa-devel@alsa-project.org
DKIM-Signature: a=rsa-sha256; bh=jRyggntV3DML1K+KQIoLTZm+C3qtB9S14Swi8J04/ng=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146279; v=1; x=1796751079;
 b=LcM9J2IhfiqLRHMhrKk6FJf5iJHazY1tJ28UBT3HDJHeKjWSB55RojPWaHeLIRpwTS6l13Ob
 6mbblm6nVm/TRIJDFbzvkygpPK4dUFyEETLFZmbqm5P4/LhcuLOeZAixtUw+fVHvVpFxUw4B0WR
 PUyDaJCwVORwhvTv+Pe3JSJs=
X-Envelope-To: alsa-devel@alsa-project.org
Received: by smtp.migadu.com with ESMTPS id 00fb97c3fe7c63ae;
	Tue, 01 Dec 2026 17:31:19 +0000
X-Mizu-Trace-ID: 00fb97c3fe7c63ae
X-Migadu-Flow: FLOW_OUT
Message-ID: <59f99b1e-b1c5-4953-aab5-c6eb3e869f80@linux.dev>
Date: Tue, 1 Dec 2026 18:26:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] ASoC: codecs: add SN622x SDCA SoundWire codec
 support
To: Qianghua Wang <qianghua.wang@senarytech.com>,
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, alsa-devel@alsa-project.org,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Cezary Rojewski <cezary.rojewski@intel.com>,
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, bo liu <bo.liu@senarytech.com>
References: <20261201025636.60506-1-qianghua.wang@senarytech.com>
 <20261201025636.60506-2-qianghua.wang@senarytech.com>
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Content-Language: en-US
In-Reply-To: <20261201025636.60506-2-qianghua.wang@senarytech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MailFrom: pierre-louis.bossart@linux.dev
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: UUPXWZSZHFFGVFLTSFV4PZP6V2R2BVQZ
X-Message-ID-Hash: UUPXWZSZHFFGVFLTSFV4PZP6V2R2BVQZ
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:24 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UUPXWZSZHFFGVFLTSFV4PZP6V2R2BVQZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>



On 12/1/26 3:56 AM, Qianghua Wang wrote:
> Add the snd-soc-sn622x-sdca SoundWire codec driver for Senary SN6220 and
> SN6224 SDCA devices (speaker SmartAmp + internal DMIC; no headset jack on
> the codec; HP/SPK analog mux is board-level).
> 
> PDE and FU paths follow the SN624x SDCA pattern (sdca_asoc, DAPM widgets).
> Bring-up only registers stay as small OEM fallbacks when ACPI init tables
> are absent; there are no debug mixer controls.
> 
> Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>

a lot of the code is copy-pasted from sn624x-sdca-sdw.c, with only an 
s/642/622/ change and the jack support removed.

Can you extract common parts and limit the duplication? It'd make the 
code easier to review...

