Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4009F606A31F
	for <alsa-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=LSnWnFIW
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 1C4C96020F;
	Sat,  2 Jan 2027 08:37:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 1C4C96020F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798875440;
	bh=o8+1Rdwq8UA/Ix/arQfQwJQ9b7ukTaJ28WlpYmQIf4Q=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=LSnWnFIW2Z7xJWKHnAnrgVaKfMiCYDYZl5gYUlROAlBPc9rN+aXnWDEVqn+u7bSt/
	 MjinwdjCa/Mu46+L9TnP+CeGF5EPcYNr3fs30APCsLWHtg+1E0N4E5ncQmAGyvHE41
	 1X1odiu0rEkOtRrFtzvHGmhMOyDKwFrUpg+42Txw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 36B09F80605; Sat,  2 Jan 2027 08:36:50 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E9245F805F7;
	Sat,  2 Jan 2027 08:36:49 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EB53CF8026D; Sat,  2 Jan 2027 08:36:44 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798875404;
	b=NEvSQP84g7ix80MlpQduQGKFDc3qjVtjYnD8NWcJK51ShQOFkrPYxosrr1fv0YCY/6Oa
	 ZnZpwKFA1wV4RI20kuvRw2EsehD1fDdaR5O7lM2mSlRMTulvq/zasi00AEux9fp2AE7xR
	 8+fMsCBRc3tIV0IubAomaqhVw46H2IKtVyDYjsk4JoUDFOdh0w20ngTw6Dn7+Nxfw0Bda
	 +v8C+lEK8WJk8iyWf/Ij0oPguMBKSMsQKTtM02lshnj8j8C7+blXU5fOEySDkVd24fBFy
	 JPTgsyY2hFkmUxlZqClCDrIXdhx/9saunV7xW95XcRpn9d6LZ6UOVv/AqYFi6MldZFA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798875404;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=o8+1Rdwq8UA/Ix/arQfQwJQ9b7ukTaJ28WlpYmQIf4Q=;
	b=PnEMDMThiPHmw3voaIjlDQYNfLHZUBdFUbcUq46jlR8j9omDA8YoqLE12KPYLGnNXNkA
	 X+30qhmMYj6WLwz0ogOoHpwwH5LtR0RaPHxBJX/Duuu0TknQYziSOcyN471lJYUA3qjcv
	 +oiLW/Lj4eWWnwsV6IuEnYvexMymtHljHY9qVJNXlaHzU/QCJkOM48hSoWfMAg8QuG+He
	 +3Y7rSOkKN3c6UtW5RRGkF6azaQKueNdU8IkZln9r5nfffD7ShLPpoBD4uwPAqZHjnND/
	 QGH5Da/nsbxVkHzEouaLu/snJ65JDOj43h3Xxbaf8m5qOFDeDnPEpQXPzIcm30TfiHA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 3EB0AF801F5
	for <alsa-devel@alsa-project.org>; Sat,  2 Jan 2027 08:36:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 3EB0AF801F5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f6e3a5dffe6900-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/987@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/987@alsa-project.org>
Subject: ucm2: USB-Audio: Add Razer Kraken V4 profile (1532:056b, 1532:056c)
Date: Sat,  2 Jan 2027 08:36:44 +0100 (CET)
Message-ID-Hash: OSG2VWBG26RM7NPWEIVRWNU3EIBVQU5Y
X-Message-ID-Hash: OSG2VWBG26RM7NPWEIVRWNU3EIBVQU5Y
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OSG2VWBG26RM7NPWEIVRWNU3EIBVQU5Y/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #987 was opened from sheno4:

Add UCM2 profile for the Razer Kraken V4 headset covering both wired USB mode (`1532:056b`, "Razer Kraken V4 USB") and 2.4GHz wireless dongle mode (`1532:056c`, "Razer Kraken V4").

Both PIDs expose identical UAC1 interfaces:
- `hw:${CardId},0`: stereo Chat playback (`PCM`, index 0) + mono 48 kHz microphone capture (`Mic`)
- `hw:${CardId},1`: stereo Game playback (`PCM`, index 1)

With the generic ACP profile, PipeWire only exposes a single playback output. This profile exposes separate `Headphones` (Game, priority 200) and `Headset` (Chat + mono microphone, priority 100) devices bound to their respective hardware mixer elements.

Tested on both `1532:056b` and `1532:056c` with PipeWire 1.6.12 (`alsaucm`, `ucm-validator2`, and live playback/capture with independent hardware volume/mute verification).

<details>
<summary>amixer controls (identical on 1532:056b and 1532:056c)</summary>

```text
numid=3,iface=MIXER,name='PCM Playback Switch'
numid=8,iface=MIXER,name='PCM Playback Switch',index=1
numid=4,iface=MIXER,name='PCM Playback Volume'
numid=9,iface=MIXER,name='PCM Playback Volume',index=1
numid=5,iface=MIXER,name='Mic Capture Switch'
numid=6,iface=MIXER,name='Mic Capture Volume'
numid=2,iface=PCM,name='Capture Channel Map'
numid=1,iface=PCM,name='Playback Channel Map'
numid=7,iface=PCM,name='Playback Channel Map',device=1
```
</details>

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/987
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/987.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
