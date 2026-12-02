Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DDC606A32C
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=EnQMgo3O;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Agyy9cjN
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 925D160326;
	Thu,  3 Dec 2026 09:30:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 925D160326
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796286633;
	bh=9cfcgdnS2M2Aj5w2hU4HZQEFja1JcKc4dj/H21HAh0E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=EnQMgo3OmVpP1s3ZP0YKLwXhFtMFNKPbUSx3UXAvE2kaNFM3n6nGUm1rD/skJKquE
	 C25UoxwrKE7Vb+Hpu1tF6OQ0BcNEn5D98Ra86qidJ2GOx01ndKi7taR8PeANRorrsk
	 /KuZ+rj4l4Z5RDwUr0ufWEWvph0Tcfw1X4pPRbtQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5D469F80613; Thu,  3 Dec 2026 09:29:55 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E04B2F80614;
	Thu,  3 Dec 2026 09:29:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A7073F804B4; Wed,  2 Dec 2026 16:50:03 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=95.215.58.185
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796226599;
	b=BcC0BxUdoZrkpXYCEgWgVukIVxqKl61L65D6bXJtL2Npa1nkgJ2PnJb9lGwvCtJ/cFct
	 QT6KU3wTnehRx1E5l2hUIoB+BUecdGdU3z8JZ8X3BNdjUnqEs0o5ZSl7uoWXlo34Gvdc7
	 sWvI7X9R5MXcKMWdsAGmNosTWXIGiNWvxXEHVobiVOJgDfz9cqBL+HVDheCfEARyxqthr
	 AxUXPCQRdvKdTEeNAk41ru8QvHOAmEDQWsELmruIkZpXvIkAm/oEM1tIUmNNsl9CpNiOp
	 RBZzlKVNCQ6zDe+54n1x5ULknbff6dr/HiofuPBFHPxzcQuIqsPMRfgIBG0Ah0R10CA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796226599;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=9cfcgdnS2M2Aj5w2hU4HZQEFja1JcKc4dj/H21HAh0E=;
	b=U7UOCvc+UTOe9dNzy8lUjILRd7k2D7ARbviu47FSdjDGHa1YMRFoSX6DF8Mr0FrmQJJ2
	 EjOy+h5bNSyURM9KlcHRjE4lpiTT5gblA12Hs0qeteNOxEuds5sLk0CyAaXRwGiwt7m1o
	 Le4z/PTp6kAwHMqlzckcHAq+5WFb9/OcZ7/7ml5Ep6ybq4d32QZeb1DoNdVNwKCngl44W
	 mDarivX0TGKsB/4+5aLiswmr7b9FkqcioBtGG4IKsVR9uExNMBLSqysLWy3grKUZkOeLL
	 jgSgEyuzecjP/ym45C+PgnR/Dj10WkSK5libg1zbv1Cz5CmKKut5lC1i3Jcql1vMWuA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=Agyy9cjN;
	arc=none smtp.remote-ip=95.215.58.185
Received: from mta1.migadu.com (out-185.mta1.migadu.com [95.215.58.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DA1CAF80424
	for <alsa-devel@alsa-project.org>; Wed,  2 Dec 2026 16:49:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DA1CAF80424
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=Agyy9cjN
X-Envelope-To: alsa-devel@alsa-project.org
DKIM-Signature: a=rsa-sha256; bh=9cfcgdnS2M2Aj5w2hU4HZQEFja1JcKc4dj/H21HAh0E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796226596; v=1; x=1796831396;
 b=Agyy9cjNS4pIcjjp1Bji6KqFOeWnXFhiEcAUw1FYc5kK/1N2VwuY2T0+dZp6sIjYTXTM4ziT
 s0U2rGm7O1zBTL8NNTPeQU/GRf5uzRZA+qgMGl6Rt/g9oQTmPLHZ4qyCfq2MNLCEdc+tdS5iIzq
 itfKg5YdxfqvD5lLZNihKsT8=
X-Envelope-To: alsa-devel@alsa-project.org
Received: by smtp.migadu.com with ESMTPS id a8385b3bed4cde6f;
	Wed, 02 Dec 2026 15:49:55 +0000
X-Mizu-Trace-ID: a8385b3bed4cde6f
X-Migadu-Flow: FLOW_OUT
Message-ID: <c5fead8a-e3e2-439b-97c2-eac7e2a041f6@linux.dev>
Date: Wed, 2 Dec 2026 16:40:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] soundwire: multi-direction stream API
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Sanyog Kale <sanyog.r.kale@intel.com>, Mark Brown <broonie@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
 <15407490-13c6-432a-80f6-ceb8acf5112f@linux.dev>
 <1dbe1208-dd21-42be-a005-f2cf4744e12f@oss.qualcomm.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <1dbe1208-dd21-42be-a005-f2cf4744e12f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MailFrom: pierre-louis.bossart@linux.dev
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: HBT2ILRH64UM4YET6SENORPC2X5SKOSW
X-Message-ID-Hash: HBT2ILRH64UM4YET6SENORPC2X5SKOSW
X-Mailman-Approved-At: Thu, 03 Dec 2026 08:29:42 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/HBT2ILRH64UM4YET6SENORPC2X5SKOSW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>



On 12/2/26 12:36 AM, Srinivas Kandagatla wrote:
> On 12/1/26 4:44 PM, Pierre-Louis Bossart wrote:
>>
>>
>> On 11/30/26 11:40 PM, Srinivas Kandagatla wrote:
>>> During Speaker Protection patches for Qualcomm SoCs, Pierre suggested
>>> that we should add support to multi-direction in sdw_stream.
>>>
>>> This patchset is to start that discussion on how these apis should look
>>> like.
>>
>> Thanks for starting this!
>>
>>> Some SoundWire codec-codec links drive more than one direction on the
>>> same BE and the two directions are coupled on the bus: they share a
>>> bring-up sequence and want to fail or succeed together. The first
>>> in-tree case is WSA playback plus V/I-sense feedback on the same BE
>>> (DSP speaker protection and thermal/excursion feedback).
>>
>> Humm, maybe before we start looking further, can you clarify if the
>> feedback has the same format as the playback PCM? I vaguely recall that
>> some amplifiers use custom formats, e.g. 10bits, for IV sense. The
>> resolution doesn't need to be as precise as for PCM, does it?
> 
> For dai links with multi-direction flag there is a fixup callback where
> we set the format constriants for VI in our speaker protection dai-link.
> 
>>
>> I initially thought that we could combine all ports for all
>> 'constituents', but if they transport different data formats we do have
>> to stick with the rule 'one stream - one data format'.
> Not necessarly because the format for codec-to-codec like in this case
> is not necessarily same, VI module only supports fixed format.
> 
>>
>> The second question is whether the goal is to only deal with the
>> direction problem, or if we want a way to 'link' or 'bind' data streams
>> that need to be prepared together and later activated together. In that
>> case you could simplify the API to 'sdw_multi_stream' and forget about
>> the direction?
> 
> Its both. That is good idea.
> 
>>
>> The feedback in your example does flow in the opposite direction, but
>> for companion amps the data comes from the main amp. SDCA also has a
>> concept of a DSP-generated 'enhancement' stream that would flow in
>> parallel to the main playback stream.
>>
> That should not matter I guess, in that case codec-codec without any
> multi-direction flag should work.
> 
>> One important point is also that the concept of multiple streams is
>> 'hidden' below the ASoC dailink level, where I don't think we can work-
>> around the direction. This API would only be for low-level data that is
>> not exposed to userspace, ever.
> correct.
> 
> IOW the Linux drivers would provide
>> configuration capability but no PCM devices/DMA support for those
>> auxiliary streams.
> true.
There's yet another case that I just thought of, in the SDCA spec there 
are mentions of amplifiers providing speaker protection information to 
other amps, so that all amps adjust their volume. Amps could be on the 
same link or use low-latency loopback capabilities on the manager for 
the cross-link connections. Having this 'multi-stream' without any 
mention of direction could cover this case, what really matters is the 
prepare/activation done for all constituents.
