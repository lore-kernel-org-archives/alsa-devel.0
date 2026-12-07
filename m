Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E90606A31D
	for <alsa-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=movWkBTR
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 77AA360223;
	Mon,  7 Dec 2026 13:02:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 77AA360223
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796644934;
	bh=rdrrJ0QicHiaYiTtS8keqrNBUOCks8YvUys55RBgHPw=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=movWkBTR7DnjNqc7EUSrUmP21Ww9a9VruTRF1/duxww8mJogIJOH0XI/Y1zj4OBxj
	 w0BuJ+qBdYY6sB5pSUSlbgCjw/s4w/ytLjRI8pP7Uj766ymuejxcg6f1rda3P+l+lV
	 GxGjf/5hNDcWuyJbd+ckFEm7wZtppYmbzWHP3Krw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E1D04F805F1; Mon,  7 Dec 2026 13:01:41 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2F043F805FE;
	Mon,  7 Dec 2026 13:01:41 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 96E89F805A8; Mon,  7 Dec 2026 13:01:33 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796644892;
	b=p8/7nLgF7y3ts8+/s/BlriJGOFYeHyBSAD5pcIhDbg/B/tSSg2BDoHQmsUC+0X1s9hEU
	 tj3T+VYcSK10u6NIKQpFUgwE1VGccDEpwJ+j5tIfCMUFPXKE3nAw8IPk+f9XTftxdjyFQ
	 tKytv+/KRAoV6RUXbPvBojfDcrXSOubq58ufStstd64dB6Diop557bbUqHVujj9OarhuA
	 s01Oo4XrWVd4GbIeD0Ffq7sxs9SI15k/aHOdqGSY3192zVLtNgTdRxuPXhDfn17/Fh5Z2
	 skMv0Tv8Rhjvz4UOkXcLwAmjHuPbZykC+Bg41lADAXsZDCd5zw8xJ7xBoiXiatfsIwQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796644892;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=rdrrJ0QicHiaYiTtS8keqrNBUOCks8YvUys55RBgHPw=;
	b=LXEtepYxMc7DoR1Ry2lda6bbj9I58S/N8V9csFMc2Nj4N9+stur4bV2zI0NRofxAVMxO
	 2h+RR/+8NlQYk8jyVhOQ3jwa6rtMSvpm7SA9BiS+okUvj7hiS3qJRnp+GkT6qV19tQVbJ
	 HIf1bivqsoVxykj6pmV2WVgsLmk/TvJYSofxMQ1y/YHweYtQgziy2yzkK9nwRFmFMwcEj
	 h1NDIJGH3yYWQFXKPlUUfjHRxFyp74AiQYk/YXJayfUiTuksG5lk7LvFKc0LW99D4wo8l
	 HqZEyD24NxdkinAqRrHtSDM+RulOEwAHEr75583nH51HWZ6lzCooAIErody9Yvpu9MQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 4100CF80073
	for <alsa-devel@alsa-project.org>; Mon,  7 Dec 2026 13:01:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4100CF80073
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18eef701e5297d00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/945@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/945@alsa-project.org>
Subject: USB-Audio: Audient iD14 MK2: initialize FU12 monitor-mix volume to
 unity
Date: Mon,  7 Dec 2026 13:01:33 +0100 (CET)
Message-ID-Hash: PTN3X6EZLBARLVG56CDLCIO24JZ64YNU
X-Message-ID-Hash: PTN3X6EZLBARLVG56CDLCIO24JZ64YNU
X-MailFrom: github@alsa-project.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/PTN3X6EZLBARLVG56CDLCIO24JZ64YNU/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #945 was opened from ZeuSJke:

Initialize all four channels of the Audient iD14 MK2 (`2708:0008`) FU12
monitor-mix playback volume control to unity (`127`, 0 dB) in
`FixedBootSequence` and the `HiFi` verb's `EnableSequence`, matching the
handling already used by `Audient-iD14-0002.conf` (commit `b9e082e9`).

On the Audient iD14 MK2, FU12 attenuates the right channel while leaving
the left channel at 0 dB, causing severe stereo imbalance or complete
right-channel silence when any value below `127` is present (for example,
after an unquirked session or a stale `/var/lib/alsa/asound.state`
persisting `0,0,0,0` across boots/hotplugs).

A `ControlExists` check handles both `"Monitor Mix Playback Volume"`
(from kernel commit `9c0564fc`) and the legacy `"Speaker Playback Volume"`
name on older kernels.

Tested on real Audient iD14 MK2 hardware (`2708:0008`, `bcdDevice=1.11`)
on Arch Linux (kernel `7.3.6`, PipeWire `1.6.12`, `alsa-lib 1.2.16.1`):
- verified both `FixedBootSequence` (`alsaucm -c hw:iD14 set _fboot ""`)
  and `HiFi` verb (`alsaucm -c hw:iD14 set _verb HiFi`) restore
  `Monitor Mix Playback Volume` from `107,107,107,107` back to
  `127,127,127,127`
- passed `alsa-tests/python/ucm-validator2` (`make configs`, levels 0 and 1)
  against `alsa-ucm-conf` `4c6515d` and `alsa-tests` `53d34b6`

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/945
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/945.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
