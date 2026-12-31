Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DB2606A31F
	for <alsa-devel@archiver.kernel.org>; Thu, 31 Dec 2026 09:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=iT1QOlpA;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=oUPzE1nt
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D696460205;
	Thu, 31 Dec 2026 10:33:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D696460205
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798709599;
	bh=ma21cap5NJE4vgziWSi6/m9NzwMQsqotYN34uINlJwE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=iT1QOlpAldFew46tN64XaSLQMiZD+R1/FPxL9S4dmxDLdPGyigFmA+5nFiJHYpMpn
	 gJ8uJRXM33c5/m2TgJz4teiIp0STDJaSY7lBIwECtYjdSht0dME0rLgyFqvn+/Uf89
	 9gKXTMQbZHCMQB4eTzRpSdb/oyyeJs4/+dv0zAhc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0FA01F805F8; Thu, 31 Dec 2026 10:32:51 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id CC41EF805FF;
	Thu, 31 Dec 2026 10:32:51 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8D040F8053D; Thu, 31 Dec 2026 10:32:47 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798709566;
	b=cVuNPNolQvWTn5BmD/ZwbqpapY1FCBIB1httYsexrF1pqNSCr/jPrBRWFmmfYdkdx42k
	 kowQY/oMI8ZCSkIV0BzhXoGLnK/JWgnqdBI1ho4FuFofm/tPCHwjNawhWbRHlx5nJBo4F
	 k5/axI9RopYN/MUme67qIBuUrgMu93wjCoYjkh77tsQgOiIymYbTJ1VOxz9fnPlnI3F1T
	 TUPaO4iJhk3tjIdo83SgPP375yjXMmFXauksZX0I/+dTHfL9PuLMpNTr82RR4C7KazC7L
	 1rOjsPHfQMKTsCdX6d89/zp/vAjoAuQG6bFROnJPrDi8ebkUYBVB0rZ4Gn9Y7/iIlbg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798709566;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=ma21cap5NJE4vgziWSi6/m9NzwMQsqotYN34uINlJwE=;
	b=PqYhpC0cY4X8o5SKLIPiW+cL1cVcSdn8EBc1Mt1TygqDJO6AmJu/SWJx112SUXedbJLh
	 FDw+OSAXWZ9w6NlGSo2esAwbTVSfi8X01AvfLNHgmZS8uqZNOCMf+aDvkhXnhfotD16Aj
	 DQZ17A3Ed7CtozgrZYgxgyY48mgXrbqDYvmPEBjK7EolTi5XqSlhUyOnTiEkzUtmGhoXB
	 V0eKkR1PIk3gySAiLSto0wuuk/7Wruw7gwkMJR5glfr8oxZLVvgTMgboaBaOqB07egI+R
	 HYJdQg8emhzPCFEtMJ6q0RLEyCKPr38YSIgGJH08ZAswbwMi1ibS9xyQJF3dOm+ISIQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256
 header.s=20260906 header.b=oUPzE1nt;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id BEF54F8007E
	for <alsa-devel@alsa-project.org>; Thu, 31 Dec 2026 10:32:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BEF54F8007E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de
 header.a=rsa-sha256 header.s=20260906 header.b=oUPzE1nt
Received: from bka.molgen.mpg.de (bka.molgen.mpg.de [141.14.17.6])
	by mx.molgen.mpg.de (Postfix) with ESMTP id CE8804C4DCD733;
	Thu, 31 Dec 2026 10:31:28 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: alsa-devel@alsa-project.org
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [PATCH] seq: Reject reads that are not a multiple of the packet size
Date: Thu, 31 Dec 2026 10:31:23 +0100
Message-ID: 
 <c33696cbb5b600ad55d072eda5ffe584237dcb5f.1798708976.git.pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de;
 s=20260906;
	t=1798709489;
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding;
	bh=EL9IOg+veiI+RHSRQaJhxsdjuKAu+nBpQcNhWx8dIHs=;
	b=oUPzE1nt/pTaYZRhvtVte5PapvcZ+z7JyJvnJEVTEsMUe5E4XZ53T1X0TDoklcBI82frkjnlI1Ra
	BxIy/UfPqx2bqfdm2i1IOxacCZw9VJ8/TP0i4Xc4ewxZ3NBq7fpN1D0mIqDt8pyW5sKjHJw7obUbt7
	oAUxzddr8h1cYz3Oy/nw9zkmYsiF7FGBLt3kqsdKr93xKwHFJAORx60iL6biEeDyV7BVvP75mQcC7N
	K9EapwMFwYbzI139zfwibn00K9EJQmok3Xpo/VX+brb73lemkaVsVW1BK3KZ3o3hJtlDSnSAgnoL8v
	4Zgm9Lek2OY/8SrQCPmGp3ujaXsHDK/g==
Message-ID-Hash: 5P32YYXZZQTGJFA6WNOO25NWDAQFIPUJ
X-Message-ID-Hash: 5P32YYXZZQTGJFA6WNOO25NWDAQFIPUJ
X-MailFrom: pmenzel@molgen.mpg.de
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/5P32YYXZZQTGJFA6WNOO25NWDAQFIPUJ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

PipeWire 1.4.9 crashes on Debian sid/unstable (i386) with Linux 6.11-rc5:

    pipewire[1904]: segfault at 455b4a1 ip b5b117df sp bf889120 error 4 in libasound.so.2.0.0[b37df,b5a7d000+ad000] likely on CPU 0 (core 0, socket 0)

    #0  0xb5b117df in snd_seq_event_input () from /usr/lib/i386-linux-gnu/libasound.so.2
    #1  0xb5b11ab7 in snd_seq_ump_event_input () from /usr/lib/i386-linux-gnu/libasound.so.2

Linux since 6.5, when built without CONFIG_SND_SEQ_UMP, accepts a
midi_version > 0, but still delivers the 28-byte legacy events. This is
fixed by Linux commit 8765429279e7 ("ALSA: seq: Check UMP support for
midi_version change"), but affected kernels are still in use.

alsa-lib expects 32-byte packets in this case. So, for a single event,
snd_seq_event_read_buffer() sets ibuflen to 28 / 32 = 0, and
snd_seq_event_retrieve_buffer() decrements the unsigned value without
checking it. ibuflen wraps around, the buffer never counts as empty
again, and the following calls walk past its end until they hit an
unmapped page.

The kernel only returns whole packets, so return -EIO for anything else,
including an empty read. The buffer stays empty in this case.

A read whose size happens to be a multiple of both packet sizes, that is
of eight legacy events, is not detected. The events are misinterpreted
then, but all accesses stay inside the buffer.

Fixes: 2aefb5c41cc0 ("seq: Add UMP support")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:

    Assisted by claude-opus-5-6.

    Tested with the reproducer seq-short-read.c (see the reply), which simulates
    /dev/snd/seq. One 28-byte event in UMP mode: segmentation fault before,
    -EIO after. UMP and legacy events of the right size are read as before
    (1 and 700 events). Not tested on an affected kernel.

 src/seq/seq.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/src/seq/seq.c b/src/seq/seq.c
index b9d9c041..b83534f6 100644
--- a/src/seq/seq.c
+++ b/src/seq/seq.c
@@ -4507,6 +4507,11 @@ static ssize_t snd_seq_event_read_buffer(snd_seq_t *seq)
 	len = (seq->ops->read)(seq, seq->ibuf, seq->ibufsize * packet_size);
 	if (len < 0)
 		return len;
+	/* the kernel returns only whole packets, unless it disagrees on their size */
+	if (len == 0 || len % packet_size) {
+		snd_error(SEQUENCER, "unexpected read size %zd (packet size %zu)", len, packet_size);
+		return -EIO;
+	}
 	seq->ibuflen = len / packet_size;
 	seq->ibufptr = 0;
 	return seq->ibuflen;
-- 
2.56.1

