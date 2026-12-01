Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5502606A339
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=COo8ay6s;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yl1avfmB
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 373B46070A;
	Wed,  2 Dec 2026 12:03:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 373B46070A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209434;
	bh=kYgEaFgrXQALnqHRmB2j7y9KGx6cW+eq5wmHjejoTTo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=COo8ay6sNnmMXaE6/fZH6Fi+hjfxBx2Y2xS9z97c/FESsoYvICWeiaoyUsEbS2A+o
	 CqDEad7HsBfIhsUWOilh3FuR0Fnp+AS3OszbihW5ZH5T9zc0fKSWELpHlABy9+JgiP
	 lEpbLCFViPzDzmwg3zjvw84Qe0FZ17PD+sljn4Fs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4C532F89847; Wed,  2 Dec 2026 11:41:50 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2E927F89F38;
	Wed,  2 Dec 2026 11:41:50 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BB893F80537; Tue,  1 Dec 2026 18:31:21 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=95.215.58.66
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796146277;
	b=crZ070Pihy039TZklG914jF8srZsXlfnQMuFk89PFBLUhT0PxT94PGS80dPV7J0seEP9
	 gVtQu9ROzZhwJjwz1Wp6LarhZ4B8cTcheZGprTBHPtmFZoD5pmfQ4wg2vm7rWPvc2Nx2H
	 H5iWljHU6Bdk646qrRHlNmKB/DYmXSo7LRilKom6dCSBPqiiPAmxghtFNYEKPjMRvYQWp
	 EjEOIU/KkWwC+Q2cUvhtT5yk+QYOMOBdsmDwtoU2orxiH/lEavm5lDV3DoTVcw/J9A3YN
	 X3QM0H591YVo0r26BRvqSpnKk1ELgovvMh+amlvqZduyv9FfFllmJL3kwQ/yKeo9/5Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796146277;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=kYgEaFgrXQALnqHRmB2j7y9KGx6cW+eq5wmHjejoTTo=;
	b=InY3bbS2gXrJy8RTH6BfuAJjsvOdOBR0w5FmMvftTceCGm6ioAkmcgW1p/KwCGG+pNAH
	 Xt2Kyzfpp+UcxElpBx318vDEvTtpM5EQvvVnd+/sOnf8wBnsmE7VL6kjEKEGvSahvOQE2
	 AnkRtKjG5Q9pdcdHG+IY0b9jwmCv3/BP5sOJH7rvZTM9Cp8YHyn6zSCvMjjvc2sehDNmb
	 yJqOYgQIG32aHTkSONsRDpRyb503A998H8UPJ/y+DFMmcJGav8LOLb/38lDNlu2hQGrKH
	 o3Dj4C22FtDD0oQKovgggRnKbucFlHRIZeba7JhVm2ySlvDtFY1fbACM67AZTwkWrEg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=Yl1avfmB;
	arc=none smtp.remote-ip=95.215.58.66
Received: from mta1.migadu.com (out-66.mta1.migadu.com [95.215.58.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 16958F8049C
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 18:31:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 16958F8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=Yl1avfmB
X-Envelope-To: alsa-devel@alsa-project.org
DKIM-Signature: a=rsa-sha256; bh=kYgEaFgrXQALnqHRmB2j7y9KGx6cW+eq5wmHjejoTTo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146274; v=1; x=1796751074;
 b=Yl1avfmBE+l3mJOWhJ9j6YBX7Gsz4FR4aLTKHWlmwwujXMLEx6AHOrLKboV5wyWTj6cJnecZ
 tkrMSoKJUawrYR6PQFfKFJeWNQbPcR96rYwHwGJZyt6iE6oOl1jJRhl8KUP9+vtird6wmje5GSW
 eMAdyDUt1TgQbeQ4k6ORUIjs=
X-Envelope-To: alsa-devel@alsa-project.org
Received: by smtp.migadu.com with ESMTPS id 91b4f8bee4bdac7c;
	Tue, 01 Dec 2026 17:31:14 +0000
X-Mizu-Trace-ID: 91b4f8bee4bdac7c
X-Migadu-Flow: FLOW_OUT
Message-ID: <15407490-13c6-432a-80f6-ceb8acf5112f@linux.dev>
Date: Tue, 1 Dec 2026 17:44:55 +0100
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
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Content-Language: en-US
In-Reply-To: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MailFrom: pierre-louis.bossart@linux.dev
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 4CGPXFK3Q2WGJQN3LWXXH5OXI7Z3O4ZD
X-Message-ID-Hash: 4CGPXFK3Q2WGJQN3LWXXH5OXI7Z3O4ZD
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:24 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/4CGPXFK3Q2WGJQN3LWXXH5OXI7Z3O4ZD/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>



On 11/30/26 11:40 PM, Srinivas Kandagatla wrote:
> During Speaker Protection patches for Qualcomm SoCs, Pierre suggested
> that we should add support to multi-direction in sdw_stream.
> 
> This patchset is to start that discussion on how these apis should look
> like.

Thanks for starting this!

> Some SoundWire codec-codec links drive more than one direction on the
> same BE and the two directions are coupled on the bus: they share a
> bring-up sequence and want to fail or succeed together. The first
> in-tree case is WSA playback plus V/I-sense feedback on the same BE
> (DSP speaker protection and thermal/excursion feedback).

Humm, maybe before we start looking further, can you clarify if the 
feedback has the same format as the playback PCM? I vaguely recall that 
some amplifiers use custom formats, e.g. 10bits, for IV sense. The 
resolution doesn't need to be as precise as for PCM, does it?

I initially thought that we could combine all ports for all 
'constituents', but if they transport different data formats we do have 
to stick with the rule 'one stream - one data format'.

The second question is whether the goal is to only deal with the 
direction problem, or if we want a way to 'link' or 'bind' data streams 
that need to be prepared together and later activated together. In that 
case you could simplify the API to 'sdw_multi_stream' and forget about 
the direction?

The feedback in your example does flow in the opposite direction, but 
for companion amps the data comes from the main amp. SDCA also has a 
concept of a DSP-generated 'enhancement' stream that would flow in 
parallel to the main playback stream.

One important point is also that the concept of multiple streams is 
'hidden' below the ASoC dailink level, where I don't think we can 
work-around the direction. This API would only be for low-level data 
that is not exposed to userspace, ever. IOW the Linux drivers would 
provide configuration capability but no PCM devices/DMA support for 
those auxiliary streams.

> Today callers like sound/soc/qcom/sdw.c hand-roll that: call
> sdw_prepare_stream() / sdw_enable_stream() per direction, open-code
> rollback when the second direction fails. The branching lives in
> every driver that wants a multi-direction codec-codec link.
> 
> -- DO NOT APPLY THIS PATCH ---
> 
> This RFC proposes a small first-class object for the concept, so the
> coupling is expressed in the type rather than left to caller
> discipline:
> 
>    struct sdw_multi_direction_stream;
> 
>    void sdw_multi_direction_stream_init   (struct sdw_multi_direction_stream *md,
>                                            const char *name);
>    struct sdw_multi_direction_stream *
>         sdw_multi_direction_stream_alloc  (const char *name);
>    void sdw_multi_direction_stream_release(struct sdw_multi_direction_stream *md);
>    int  sdw_multi_direction_stream_add    (struct sdw_multi_direction_stream *md,
>                                            struct sdw_stream_runtime *stream);
> 
>    int sdw_prepare_multi_direction_stream  (struct sdw_multi_direction_stream *md);
>    int sdw_enable_multi_direction_stream   (struct sdw_multi_direction_stream *md);
>    int sdw_disable_multi_direction_stream  (struct sdw_multi_direction_stream *md);
>    int sdw_deprepare_multi_direction_stream(struct sdw_multi_direction_stream *md);
> 
> A group with one constituent behaves exactly like calling the matching
> sdw_prepare_stream() / ... directly, so callers can use this
> unconditionally instead of branching on dai_link->multi_direction_codecs.
> 
> prepare/enable do all-or-nothing rollback: on failure at step N the
> earlier streams are torn down in reverse order. disable/deprepare are
> best-effort (first error returned, all entries walked) so the bus
> always ends up quiesced.

sorry, I am confused by the prepare/enable notation. Did you mean that 
all streams are prepared in all-or-nothing manner, and separately that 
the enable is also all-or-nothing? we're not combining prepare and 
enable, are we?

edit: the patch2 does suggest combining prepare and enable in the same 
routine, that's how I understand qcom_snd_sdw_build_multi_direction_stream()
This isn't how the Intel/AMD implementations work, see 
sound/soc/sdw_utils/soc_sdw_utils.c. There are different callbacks for 
prepare and trigger, not sure how they could ever be combined.
> sdw_multi_direction_stream_init() exists for callers that want to
> embed the handle in their own state (dai_link drvdata) and avoid any
> allocation on the PCM hot path; _alloc() is kept for callers that
> prefer a heap handle. Both expose the same lifecycle entry points.
> 
> Patch 2 illustrates the shape at the call site by converting
> sound/soc/qcom/sdw.c. qcom_snd_sdw_prepare() and _hw_free() lose their
> hand-rolled rollback and funnel single-direction and multi-direction
> links through the same code. Patch 2 depends on the WSA
> speaker-protection series for the multi_direction_codecs dai_link
> flag; it is included here to validate the API shape and is not
> intended to land through the SoundWire tree.
> 
> Open questions
> --------------
> 
> 1. Future: coalescing the bank switch.

I think you mean that all 'constituents' of a multi_stream would start 
at the same time on the same frame boundary?

I wonder how difficult that would be - in theory it's a broadcast write 
command that doesn't depend on the number of ports, directions or 
configuration.

One could push-back and argue that a single bank switch isn't really 
needed, given the internal delays inside the peripherals and the lower 
resolution of those additional data streams. Another point is that no 
one will have a test rig to check if the synchronous start is actually 
happening.

Ironically I think the prepare case is more complicated. One could have 
a first pass to configure the bandwidth needs for the regular stream, 
then a second pass for the next constituent. If that requires a clock 
scaling or the use of another data lane this could be interesting to unroll.

At any rate, this is a very interesting extension indeed, thanks again 
for starting this thread.
