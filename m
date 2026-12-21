Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA863606A31A
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 03:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=W8iVzUYs
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6881A601EC;
	Mon, 21 Dec 2026 04:39:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6881A601EC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797824370;
	bh=tmIc07CTy5bINKsewqQNriwG+MRvWM6cxTvMIv5Z7tI=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=W8iVzUYstro7Je6UuqaCjM9KqTPd4XMiNqAy2SLun3NMyNAPY/WmNMnI5PzOoI6C9
	 9MMaDuYjP9HFDQ7EqKVQ5X2A6EZ6toXW9TxHpKO/FtfEp2tMLxGFOMYj+fzv4qBAv8
	 hn/GS3N+OYNXlO+fcVOwaFjhrtepjVcrumjFcUv4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5A673F80611; Mon, 21 Dec 2026 04:38:57 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1B82FF80612;
	Mon, 21 Dec 2026 04:38:57 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B9507F8053D; Mon, 21 Dec 2026 04:38:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797824328;
	b=lDthvxbevxw3V9v8nRhVh06ZCoBrzADh32UPE8MwHsxFpFD5c9l8burnjhq0GrVzm1yo
	 t7kESJgqvQWJpVTbRGNCkUXqsVuPD2LQygl7ZaGuug2P1Q0BUBpNWySlUSILmquiuri9s
	 ppDaFczNm0p4JLG5ZyS/9fKANiiKMnYj5hzPEwiTQCwqTJiDmtBPWVyWYM973BMKFxOi/
	 hdiGLrW6P8L8GMrPh1hHB0lRkVJXsRWtmFQ4QVbFwDZf5tP0+1+I2M3snFAdx0p6SGX6R
	 WfI9yCnRgOBduRmXJGSJ5nPH67KAsHJgBHH94peWfcbaabqov8aG4my6Ah6jSDSYd2A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797824328;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=tmIc07CTy5bINKsewqQNriwG+MRvWM6cxTvMIv5Z7tI=;
	b=G+JHm4SH3dDkQlAyN/nMyMDYHwWtjsLkMselGwSn1G8oisLqK2Gp7n0WD6DzxzWRnz9U
	 kUhp04Mum5N2fMMM0XgTDmRqr71hQ36oMmEQmVXUDDSnkW71Z/h51j5nd0UH1EvJYyM+l
	 NQemeNAc4RtqwZK2nzvbnPWDnjFALVP8m48I6FqVa/1hVkY8IZbRBf4E9B6x3vnQHjB3g
	 x3PKkwAkYtjc/y/2BJL+pTVoeVc3MSvC6/pvp9dlMVG048aqYcETX+MAhqdpgA0zMbIDN
	 Td8QdsPVgpx1LW8It/aAljpNurVJJOQo/IcQPIp6y+xnTwJnY77u9KPpyFBOAQe+4hQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 6F510F8049C
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 04:38:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6F510F8049C
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f327b33958f600-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/893@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/893@alsa-project.org>
Subject: USB-Audio: Add Teenage Engineering TX-6 and TP-7 profiles
Date: Mon, 21 Dec 2026 04:38:50 +0100 (CET)
Message-ID-Hash: G2VHP6E5NAKXBVU3XI63V5IILCZID3MM
X-Message-ID-Hash: G2VHP6E5NAKXBVU3XI63V5IILCZID3MM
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/G2VHP6E5NAKXBVU3XI63V5IILCZID3MM/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #893 was edited from Jbsco:

Add UCM2 profiles for two Teenage Engineering devices, one commit each: the TX-6 mixer (`2367:801c`) and the TP-7 field recorder (`2367:0019`, `2367:8019`).

## TX-6

The TX-6 sets its USB channel layout from its own system menu, in one of four modes: 2 ch, 12 in, 12 out, and 12 in / 12 out. Every mode enumerates with the same USB ID and the same configuration descriptor layout, and only the channel counts change. The profile reads the two `bNrChannels` fields with `${sys-card:[type=hex,pos=...]device/../descriptors}`, as the GoXLR profile does: offset `0x36` for playback and `0x4b` for capture.

The HiFi use case exposes, per direction:

- 12 channels: six stereo devices, `Channel 1` to `Channel 6` for playback and `Channel 1 Input` to `Channel 6 Input` for capture. USB channel pair N carries mixer channel N.
- 2 channels: one stereo device, `Main` for playback and `Main Mix` for capture.

The 2-channel devices use their own device names, so routing saved for `Channel 1` does not move to the main mix when the mode changes.

The Direct use case keeps the raw stream for DAWs, with channel counts from the same two fields. Its macro call sits inside an `AlwaysTrue` condition, as in `HDA/Hdmi.conf`, so it expands after the channel conditions.

## TP-7

The TP-7 enumerates in audio mode as either `2367:0019` or `2367:8019` and presents 6 channels each way at 96 kHz. Its descriptors stayed byte-identical after re-enumeration with RATE at 48 and 96 kHz, JACKS at input, output and headset, and SOURCE at manual, auto and digital, so the profile has no conditions. `2367:0019` is also used by its MTP file transfer mode and by its powered-off mass storage presentation, neither of which creates a sound card.

The HiFi use case exposes:

- playback: `USB I`, `USB II` and `USB III`, the names the TP-7 shows when a track's input source is set to USB.
- capture: `Track 1 / Mix`, `Track 2` and `Track 3`. While recording is armed these carry each track's input, and during multitrack playback the recorded tracks. In library playback pair 1 carries the stereo mix and pairs 2 and 3 are silent.

The Direct use case keeps the raw 6-channel stream.

## Testing

Hardware-tested on Manjaro with kernel 7.2.3, alsa-lib 1.2.16.1, PipeWire 1.6.8 and WirePlumber 0.5.17.

TX-6, firmware 1.3.3:

- 12 in / 12 out: WirePlumber selects HiFi with six sinks and six sources. A tone sent to each `Channel N` showed on mixer channel N's meter and was heard on the main output. A line source on mixer channels 1 and 4 arrived only on the matching `Channel N Input`.
- 2 ch: HiFi exposes `Main` and `Main Mix` with no errors in the WirePlumber log. A tone sent to `Main` was heard on the main output.
- 12 in and 12 out: descriptors captured in both modes carry the expected counts at the two offsets. The resulting layouts were checked with `alsaucm dump text`.
- The `multi` sample rate setting adds 44.1 kHz to the format descriptors, which follow the two channel fields, so the offsets are unchanged.

TP-7, firmware 1.1.11:

- WirePlumber offers HiFi with three sinks and three sources, with no errors in the log.
- With track sources set to USB II, USB III and USB I, a tone sent to each `USB` device arrived on the track using it, at the level sent (-18 dBFS) and with no dropouts over 16 s.
- A three-track recording played back with each track on its own capture pair.

The upstream validator (`ucm-validator2`, `make configs`) passes against alsa-ucm-conf `f2bead5` and alsa-tests `53d34b6`.

[alsa-info.txt, TX-6 in 12 in / 12 out mode](https://github.com/user-attachments/files/34110897/alsa-info.txt)

[alsa-info.txt, TP-7 in audio mode](https://github.com/user-attachments/files/34113535/alsa-info.txt)

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/893
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/893.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
