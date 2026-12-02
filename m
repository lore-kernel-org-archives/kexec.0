Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32AF0606A687
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 22:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a/wiPazE;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Q/ULWRb9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nzG0CPlwBpHedLYUs20v8fXRMUKwvMXzFXLxHjLqKOw=; b=a/wiPazEpI64ps7ku4/I8VycVq
	p7UB0JPU97ZioLHXJbgriQeJUfoN3ZC/+nReBu47ZINggX6RQnxeiMeN+1iRQW4r+ekex+VWjTIBN
	b1JQXh411AlcYmYUVFJrBgDpMOTCkW0p6/EEvnlnMP/vWUDYLiLDNPJgkbfTZbVAX3VeWtZoM3io2
	Q438ab3FpOHPP/ivM06BO/xKV++0uqJiDQgHd+gjFuLcdfOSfa0q7b6wT+WNrzQXMFzwGvs/fMOeR
	C6S5bwcpfizKJU4cJYH6lI8jrHCYcIKIIGtlAsE1aiASi/vei+TLmkpgrbQdl+yk9msGnLlB8Ah4S
	UgDqwhLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt4B-0000000CwdF-3VQ2;
	Wed, 02 Dec 2026 22:44:47 +0000
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt49-0000000Cwby-057y
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 22:44:47 +0000
Received: by mail-yx1-xb131.google.com with SMTP id 956f58d0204a3-67db23d8892so14659745d50.2
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 14:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251484; x=1796856284; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nzG0CPlwBpHedLYUs20v8fXRMUKwvMXzFXLxHjLqKOw=;
        b=Q/ULWRb9lgnTJkSnklzbN/Uwb4kKJPd/EbVyqLyMSIWyMaDGEBCbrGSuACvgd3dvDC
         Vv68WYSQk0nChsvuE6quhMn/UphxNp4IFh6Gj8JLOR1oe1ovjy6EY4XqVJWoVLbwkZN/
         DKnVXoqygYWgBBbGZABWEiZHrB10tfZe/E5oQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251484; x=1796856284;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzG0CPlwBpHedLYUs20v8fXRMUKwvMXzFXLxHjLqKOw=;
        b=HlAqJmEPomuC7clUQH3fsqL5MH7HH2L3kjyC+gzXbgncb1WtJXy0iTIrr8DxStv2pb
         UeHPAkRkdvCvNMc2jjynLDlWDeaCzaF0sMTJaSz+d+nlZqDSNeMgz1IdVdA29txhvZhs
         lxukizRQv/Cw4qBsGnj5Fd0L0CQvaKUAWrJ7UCgPsZPzvefKRt+fCS6wHhBxTDMHZ9Cw
         ILwL3E3mxtpvqKBzMN9wJeL/oadk7Os9XTaiT6x4NWM6WRNH6zBPNHWcuw7iguzYBBjq
         4ESb9M6tnPgGW0IO0hS0CiIFobrPElrFlMN3DhMMc2vCebTZkD0d1BkIFZ9mha2hRfPg
         kUww==
X-Forwarded-Encrypted: i=1; AL+hErGgID8XMHzsQIdC1VGI0d9Nc6B6LcZak9+gXWLJKhsc/8EWTiXtFRba/AXpCt7Ex5PF+xLI2A==@lists.infradead.org
X-Gm-Message-State: APuU4Z/040rxo9QpofZGh7t2h1bnp1n0bx0SkYnpc/Ifv0KqRo5fxxK+
	yy9KgSf4Ypbnsma1hUlAwJDPJZhbknGjY3jnf3fTyY8NOvH+E3EXWVz/FMjGn18Calg=
X-Gm-Gg: AZFdTZeOfaCCdLc3HmWEoyVktlg4U9cJ7NxYcafbgwaXNRKK9Z9mqVhR3FI2AKlKQX9
	UWKUJgzWC9kR2Xxi+jKFLXi+JLzDkRY9hjqpenkOFo2EJsxgid0HnDY7IZwVg423qQ0oCHkQgs/
	CU+uyWB/cmSYCd2ZdOl+awuyAiVypx1qRkxT12I4xvf658Dd7nsrrohR1qfzjE1Gd9duGC2jl4j
	JdoOhWEbqfiqupMtLXCKIme+iYofG0JCD/8qEjhCbGApua4MjQj8QTHKt+/UXRCuIPx5Nd3YwYr
	1VJsyabZcKgpnjeqiORArDm+4JUL9nEJ3u/NytZaGkXeOBw6IHKJy9S9zbskta6PMScsygthplG
	Svc74OOGvfo3WRivvUhmzhXENpFP5RuWnR7chpSFHGwYDgFaY/Elh020D0EhTLnpnzT2cqrxnjX
	9YhyjvxsOcI81u1z3cz6XkBxTyVyNWqFWZEsqMjPkwQZa8u9EALcSUkse148G9BRvq8C8a3n7VB
	lujHMYbh5JmmkwRC5du/fI2HZazADoPnACdDumZYESzA6W9pfb9hamDLOfKa2a6c5s1ACdEdUWv
	hLKTJL/ArHIHmaw7aRnbDokRXeWNtzqocAF8X56o6fLIzHl+wHZ1XSCT0VB4A6edAk2FfhzxeeU
	TI6wLpCOmxYWpLcmLUAc/lpiXuzUrNCIskL0TcGLmAv3yo0GyynhXbw1lZ/ThnftGmrGSZUUGcX
	IM6dO9gsMsErywNB5zYd7zMOnRUVrs88vbVPN3bZleXoWFJEiD5JMK2RKEYhhOdofxihIbfuWRD
	K39KmL3ryyRBVaVxIRkEHY=
X-Received: by 2002:a05:690e:bc6:b0:67b:e31d:6eec with SMTP id 956f58d0204a3-67df43f2fe8mr21330084d50.29.1796251483871;
        Wed, 02 Dec 2026 14:44:43 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3394796sm18831967d50.17.2026.12.02.14.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:43 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:40 -0800
Message-ID: <be1e122ea04dc0eef367f448f24995f1710239e3.1796251200.git.chris@chrisdown.name>
In-Reply-To: <cover.1796251200.git.chris@chrisdown.name>
References: <cover.1796251200.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_144445_074873_A92100E8 
X-CRM114-Status: GOOD (  18.17  )
X-Spam-Score: -2.1 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

include/uapi/linux/liveupdate.h documents the errno contract for
/dev/liveupdate and session fds: ENOTTY means "the IOCTL number itself
is not supported at all", and EINVAL means "everything about the IOCTL
was understood, but a field is not correct". luo_ioctl() and
luo_session_ioctl() only keep that promise when the command number
lands inside their ops table. If _IOC_NR(cmd) falls outside it, they
return -EINVAL, but they return -ENOIOCTLCMD (which userspace sees as
ENOTTY) when the number is in the table and the full command does not
match.

This matters most for feature detection. Say a program built against a
newer uAPI calls an ioctl the running kernel does not have yet, such as
LIVEUPDATE_SESSION_GET_NAME on a kernel that predates it. It gets
EINVAL, which is exactly what a known ioctl with a bad argument
returns, so it cannot tell "unsupported" from "I passed something
wrong". A kernel that returns ENOTTY for the same number is
unambiguous.

It also shows up when something probes an fd it did not create, which
session fds allow since they can be passed around (eg. via a service
manager's fd store). Current glibc sends TCGETS2 from isatty() and
tcgetattr(), and its number is outside both tables:

    isatty(luo_fd)                         -> EINVAL
    isatty(session_fd)                     -> EINVAL
    ioctl(session_fd, TCGETS, buf)         -> EINVAL
    ioctl(session_fd, _IO('T', 0x40), buf) -> ENOTTY

Documentation/driver-api/ioctl.rst also says an unknown command should
get -ENOTTY or -ENOIOCTLCMD and that returning -EINVAL there is wrong.

Let's return -ENOIOCTLCMD for out-of-range numbers too, as the in-range
mismatch already does. This does change the errno for a released
interface, but the selftests only expect EINVAL for known commands with
bad arguments, and those still get EINVAL, E2BIG and so on from the
later checks. systemd's fd_get_luo_session_name() already treats ENOTTY
and EINVAL alike when it falls back for a missing GET_NAME, and its
other LUO ioctls only issue commands the kernel knows.

Fixes: 81cd25d263a1 ("liveupdate: luo_core: add user interface")
Fixes: 16cec0d26521 ("liveupdate: luo_session: add ioctls for file preservation")
Reviewed-by: Pratyush Yadav <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/luo_core.c    | 2 +-
 kernel/liveupdate/luo_session.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index a9215eca9e7e..34422b81beaf 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -394,7 +394,7 @@ static long luo_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 
 	nr = _IOC_NR(cmd);
 	if (nr - LIVEUPDATE_CMD_BASE >= ARRAY_SIZE(luo_ioctl_ops))
-		return -EINVAL;
+		return -ENOIOCTLCMD;
 
 	ucmd.ubuffer = (void __user *)arg;
 	err = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 1ed914db513d..6ea2d3d36f70 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -414,7 +414,7 @@ static long luo_session_ioctl(struct file *filep, unsigned int cmd,
 
 	nr = _IOC_NR(cmd);
 	if ((nr - LIVEUPDATE_CMD_SESSION_BASE) >= ARRAY_SIZE(luo_session_ioctl_ops))
-		return -EINVAL;
+		return -ENOIOCTLCMD;
 
 	ucmd.ubuffer = (void __user *)arg;
 	ret = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
-- 
2.56.1


