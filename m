Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22615607B8C6
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WHzz4zrC;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=nOG056TI
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C628960A3C;
	Mon, 21 Dec 2026 19:10:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C628960A3C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876632;
	bh=cblJ0BD2qUlVx3+xVWUaqFNMHLwCpvBZK9qmdY2vJIM=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=WHzz4zrC0rxzGwgbP7mT2LnxzOiXgY2RFXomqXoVVpgqg7H17rS4009ukQrQFNJmY
	 PlzbPEOqYnFY1ib8vPPmOYbYpLrfG5Hlaf4AwqSKEf/j3IxlzXmp8nTNyl8+75XZXd
	 HA0MBpUAPl2Ln3IQtJUuLfWS4Vyds1fl5rU0QWIA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BC8A2F89E00; Mon, 21 Dec 2026 18:53:15 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2844DF8997A;
	Mon, 21 Dec 2026 18:53:15 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 28FA6F80557; Sun, 20 Dec 2026 11:21:22 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=57.103.70.108
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797762081;
	b=d5Lw4WT9LPsABB8uwc2MPfGjpOPJ28XkKam/DPhwGCH2wFA5GBdN3WcPIiqbF7o7wgaW
	 6NQfnxEE25FVK5kVFTjs4gv42ZWo+2m1jCrW2yfqCOssKnx8yw8yw0IUM0hEYeiXtlH4k
	 s1HAyM1YtRA37l2tQPLHx6HD79FNdjpT0wE/js/qYOlIoRzgWZ8Wrw2uN0TT1POj5FAqM
	 RiFU17E8BuFkDv9pOIVL+cyYeoO+Vf7Ca5sNLQnchFd3LLK5mo3ue5dzCM1hLeG3jiWED
	 fnzV8NPwekhHiro3H8LCPHofqnGI1xUydUn15QpToD1Ef5N7yR+3FQKnLRXgF40xUWQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797762081;
	h=Dkim-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cblJ0BD2qUlVx3+xVWUaqFNMHLwCpvBZK9qmdY2vJIM=;
	b=H4UDmtVSd3hACcMfHzdyhCbrS3noAPU7SvwiaaW+ihLWgqUCaAv0Gl3kIVCyZ9Jge1IX
	 o6XE53oFfGSB0holIw3ToTxIZLK4VFkYk91l68DJXsTcmnDjaJGbNcLGZ9Ximch3M5fUu
	 6l+NSN59hpgtPKIaNyCvGT2+FVAthenUDz/ngQXZgXIz7ijq8XUzZeAwlW7VlCQ9A6z7Q
	 I1SyJUIN4jmJ6lz8WtWKEef2zBkDPiqlSlTPa9Myqa2fbhxsUsKIqqm1gWLwvhPOauMtr
	 IBY9eL+WTmsXoylatjSA5KbsLcrFWSip1gDCmq0J38jXJtoKMfUHRnzS5jklasyUwTQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256
 header.s=1a1hai header.b=nOG056TI;
	arc=none smtp.remote-ip=57.103.70.108
Received: from outbound.mr.icloud.com (mr-2006k-snip4-5.eps.apple.com
 [57.103.70.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 3E8B9F804D6
	for <alsa-devel@alsa-project.org>; Sun, 20 Dec 2026 11:21:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 3E8B9F804D6
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256
 header.s=1a1hai header.b=nOG056TI
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-0 (Postfix) with ESMTPS id
 C7E3D1800224;
	Sun, 20 Dec 2026 10:21:14 +0000 (UTC)
X-ICL-RepId: 01a292f8-4848-7eac-bdf6-1a1a8bb99a7e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai;
 t=1797762077; x=1829298077; bh=lOjlwTIXzctaMSHmwtGKk62C9G7CgzwKemQMwfpk1Ps=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme;
 b=nOG056TIdO2BLySLco5MXZvs+L2E+B55/huhKleU8T/ge2FrlPQqMuxPLTjn1GpXMzaWgtp+Hv2anjWMp3Q/oVbI0GvwG5H6wXBBxZA9PlCpK9iCMBJIFkVaBXmgIa8c+kqWUk+l/LRbmcGxc+gSg0jubRcs44plmvgWXpoMFf7UUa4U59RW8izQE8t7HExKLpbguuhoLCoRN5Hb2mNByAYSOGNOYZZ24cMMO+pCy/LiDDamgGaNAUKhySk2FuP2fd3d+aOvftxPLizKlPGSTillv9oeBaz/Yhl9sqkUK+ApTt17W036IIO6f2rdsPVlZ+8AiPAecA5DZm/6Tw+Oww==
Received: from core.lan (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-0 (Postfix) with ESMTPSA id
 EA0EA1800190;
	Sun, 20 Dec 2026 10:21:11 +0000 (UTC)
From: Ye Yian <shyeyian@icloud.com>
To: shyeyian@gmail.com,
	alsa-devel@alsa-project.org
Cc: Ye Yian <shyeyian@icloud.com>,
	tiwai@suse.de,
	perex@perex.cz
Subject: [PATCH] conf: USB-Audio: use PCM device 1 for IEC958 on COOLEDIT
 HIFIdelity
Date: Sun, 20 Dec 2026 18:20:52 +0800
Message-ID: <20261220102053.680752-1-shyeyian@icloud.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 7OhDBm44q_O15ATvJ46lz1QikoLCHD2R
X-Authority-Info-Out: v=2.4 cv=V6LoQuni c=1 sm=1 tr=0 ts=6b27ac1b
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=8oFlQC8TGr8A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=HxOO8S7qDNDRVQTpMkN7:22 a=y_sQRuLYfanAyLy2Fkar:22 a=NEAV23lmAAAA:8
 a=v3ZZPjhaAAAA:8 a=iWPKb6AICYUfEZxTgbUA:9 a=PRpDppDLrCsA:10 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyOSBTYWx0ZWRfXyKOPt7IeZhAw
 BWPAf5fJBBiO6zvZDr8Zd36S7iOboTlA1GRSSDFWjy6ul0ZrCzC/0x61FG1SZrJKndfSxpUoYs3
 1qejGqkAtOhDgtTmgUIfh+Ltr7wO9R0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyOSBTYWx0ZWRfXz2pCBKr0ypaq
 3ddaS4mFQaXeRqvsOpQBwO6zChCTHNFueXTww28K8FFEquw0jrTHXmgu7ta/9rhMEQVZdvpjonU
 rVnXmTiAYPvrnnfbaOpGc7o/VoOV9fwGgJljt1AouNjpIcFYMhWor/a8K6W91U1dFA+Qf6bkXjG
 9rWFCKeiFCAQlkwSvOPNMebIFrvVGGbj8hGo4oUJgW5Z4RIKhLH71BZF88PAQ9l8gm3Pdipb26n
 cEK2HnOMHOXtuNRFmdC3KkrRPZhGz88qNtuDJkA3hPa7R/b5gMT4tWSfboqzbl2Z65IiXWHgWFK
 hCQf5gstdq0v98kl06cMZ+M/8UU5QjNmnWfDDskyNSlXSI7FAq7yJQDBIwfznY=
X-Proofpoint-GUID: 7OhDBm44q_O15ATvJ46lz1QikoLCHD2R
X-JNJ: AAAAAAABRHul6LWKPukwMfhIu4Nv1agC+bg2lYNHknfSepTHE1ElNWgdQal+6fQzadNdgO
 mh+f1ErEKaTghmsZuFLDGXhze5VqQ1d2lev51JyW4dzf4nLTmO6nw1XKikAQBPa+695l4J
 oGgA3qq9sDtTYkzdKC1/V0CvkXsz6lI15xxXl0Mijm0ZtgdetxW5qPGzu46u9V01c2+QmD
 6/Gjj/R+gI/UCg5/2nFH+/YucIQd5wWXawST5sQ0kG3hlxMiLZY3CA89jYmLiO+8xn58oI
 IHDHlI3uNMFTcEPsHGQ1EB8vAReJ8OGlA+PAaKRs3Px4af9kU6+MbUYcDGTmJrs0LNOLxA
 Pl2dMNJLbHiMcLSKM0VdpTxUUQoUXcsjRHUaskgSkp8RJL5kJ77OaVCViMoffYUBTKr2xZ
 VAUSsWMQ3f9KwMeIy/SNiYapT/FUGxQ4qSG/+peyFNOw3PIzwhTr8NV2SnIrIVisJU9HL7
 NbfOHFG6spUnN4v4fJG4jdUv8x0vajG/lYrdFGYyUP0ubmpQbxIFPm1QXA3QQyEKkA7nSJ
 xEZhhXNlxjaeL1DwhQ9EUs5QU4DZPHATg3rC1q0VUDc18jzAKJWikj+nd39dfnMhYPNMor
 Ah21iyPv6YjBQhdHJ+D7qyU7jNc/SWrLqND3TUUI/aGm2QGL66c1dx7sFNiQ+c5qpkHHsE
 lfk66IyyNjcQqdByXcPfc8WPyhDIO9en++BFA3FoAUofsigACBMFN/Pz3wTY32kzLh0WFp
 zss9waI287SbI/EWJ7F4X+ROPT88qPaAle/X06cpAuMTTFUFQlRkp6YusJMlHBk0bfJrQ6
 jj/igZreQrLsiKzRWdaW/tVOegyyEIMOegqBJuHhSVpSCRZQ/9UJ3VIpMIw5+N0GlSxfX7
 DdVoNywXEZvttQWYltFK7zPhlvgc/fzcp3O6qlNUTBuYLi3vSsTAc3x4+rey3S6H7sf390
 waqjy0+tSZ/uULdGVLNE60bopF0dxmPtBM3b9Q6iknrSIqa/ERQh2IRXflguV9JuTIe9UN
 c3pvODSSLsuPQeI401daxZmtBsxcT2h9G29ZeK8f/HzbddAu3XbjhauWNqoArCMV8eXfg4
 u69zyNre/TDql6usDrBB8XY9DNmqW6bZAXHG55gG5lgPqirXAe2e6q/Boc9dEu57fURs9X
 DIfojNZLTUDHgwR5iZVVXw16UQJn9Ejr5IIKJR+CQhHdTNVk7Kfxb9tdJI7cxnv8aZUN1F
 lzKDmA==
X-MailFrom: shyeyian@icloud.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: QUCVZ77YGCTSSAE5G7UITWH4GRJVF5VI
X-Message-ID-Hash: QUCVZ77YGCTSSAE5G7UITWH4GRJVF5VI
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:53:02 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QUCVZ77YGCTSSAE5G7UITWH4GRJVF5VI/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The COOLEDIT AXF-16PRO+ sound card (0d8c:0089, reported as
"COOLEDIT HIFIdelity") exposes its analog DAC on PCM device 0
(USB interface 1, up to 768 kHz) and its S/PDIF output on PCM
device 1 (USB interface 2, up to 192 kHz).

Without an entry here, iec958:CARD=... resolves to device 0, so the
"Digital Stereo (IEC958)" output in PipeWire plays through the analog
outputs and the optical output stays silent.

Signed-off-by: Ye Yian <shyeyian@icloud.com>
---
Tested with a speaker on the optical out. Also opened as a PR:
https://github.com/alsa-project/alsa-lib/pull/<PR号>

$ lsusb -d 0d8c:0089
Bus 007 Device 002: ID 0d8c:0089 C-Media Electronics, Inc. COOLEDIT HIFIdelity

$ cat /proc/asound/card2/stream*   (trimmed)
stream0: Interface 1, EP 0x05 OUT, up to 768k   <- analog DAC
stream1: Interface 2, EP 0x0c OUT, up to 192k   <- S/PDIF
stream2: Interface 2 altset 3, EP 0x0c OUT      <- same endpoint as stream1

Before: with the IEC958 profile, stream0 is the one that goes Running.
After: same profile, stream1 runs and the optical out is audible.
(It's a PCIe card, but the kernel sees it as a USB audio device.)

 src/conf/cards/USB-Audio.conf | 1 +
 1 file changed, 1 insertion(+)

diff --git a/src/conf/cards/USB-Audio.conf b/src/conf/cards/USB-Audio.conf
index 9fb4efd3..3f829633 100644
--- a/src/conf/cards/USB-Audio.conf
+++ b/src/conf/cards/USB-Audio.conf
@@ -38,6 +38,7 @@ USB-Audio.pcm.surround40_type {
 # number for the iec958 device can be changed here.
 USB-Audio.pcm.iec958_device {
 	"C-Media HIFI Decode Audio" 1
+	"COOLEDIT HIFIdelity" 1
 
 	# "NoiseBlaster 3000" 42
 	"USB Sound Blaster HD" 1
-- 
2.56.1

