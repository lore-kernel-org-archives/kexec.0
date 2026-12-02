Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643E6606A6A5
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 06:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i5Ao2Eua;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=BZ2p2v0T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=; b=i5Ao2EualUU2b8dJ3iN1vw0Ocn
	TCTSH5xm+A3/cSsNTwi1ebZ3XuPTvqqpjkwceg3Hlf7hQnAMzyWzyMYbUlJQiNu9SFdL79A3ABocb
	nNyDJDxtvtSPqcCU61OSa4UY50K+39C/yotR7jPx0XRABNqnMnqq3UgEXZTwExqstR3jgmzhWdbZv
	ee6dWUUvTXwJkgZkEJP7dG9WlxH0G1Kvd+LSLZNKoc5ZMUgl0GhVPLR66OhIMSV9Xx8LcD/NutzI5
	kWNayGbZ2/ut/YDJ2+lckKVGIGxQPuLfiwCzj0zCUFeqY6v5iuUw4KxVBveYy1RI/RXfHxxpQppOT
	Vk0Kybwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeDx-0000000AS79-0QZF;
	Wed, 02 Dec 2026 06:53:53 +0000
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeDu-0000000AS4Q-3EqT
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 06:53:52 +0000
Received: by mail-yw1-x1131.google.com with SMTP id 00721157ae682-8b4cc793704so103666957b3.2
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 22:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796194429; x=1796799229; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=;
        b=BZ2p2v0TAGVT86OY+ryiNbLJBqM6KxU47RNRxt4vUHVpvsWxqv1DpV3CXOI4g5DKED
         fZUV0t/Nzp7RMMHFjxMOeNwqR3mb7fE7Wq308RD//TF5mO5Oahite84OzyrnRebTjMsK
         FmmWyyfyRGYH+iFzYnqHRqPzWPzfWTd74+dZk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194429; x=1796799229;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=;
        b=l5QLiXzogsB5zIMj0ueHRzsKmE78AX7l0blb6qJ4JZfi6hsAVkQZWFTGFfHdNx1woT
         x2WyCIX7Hyp4zjKuHwNFfON9aZ/7dtBAKuQt9KQuURwDDMrc0e5m7YpzFQ/lYkS5aYtX
         lidIgssgMKtjk3srkFdgo7/c3OkAqDJ7KCDXWYDTMI1F2BgveQFxNXNBd6QuvT9Ss+t3
         d6bT3ekqsLvgU2qAs10aQyTbU06EjydhwBW/5lgkx9FIZR+PZTLnyj7TD0KakfaUHeb7
         vK74A4W5MAgCH79BfARlXamuqwcENUrkd42NV7d4M56jfHPY3gCP0izitoIuv41twC7E
         KNmw==
X-Forwarded-Encrypted: i=1; AL+hErHAR1RpJnX7m8sq8vb/0Xcu/tFIJrxKdezx8uCPFU+El8mBFpfOKbP56dxWxUp8EOILmnehAw==@lists.infradead.org
X-Gm-Message-State: APuU4Z87Gn+g/ju5RWNPPZNvrGcd6m8/RswbNivqdxqLmQPYR6Nfn/bw
	Cq+lPqDuzbG73NZqodmovxhu2fRM8zklbCW9MSBxnuwU3XUSJ0nKL4lENW4wKJGsqA4=
X-Gm-Gg: AZFdTZeBNnP81ou9fGG73ObzGjH3bWqXIUXlqO4Htx+6701XKkouJmvXCGa04CyU5PZ
	QIbkvy1MOYmElCJqxVHV7sKqHIYv3aFzDleqeFgoEXed6ud2OtXlffaiqTby8bla5Q0P5HrDP6D
	j78WI213vUWSu8bzTHgx0rFZ47MB7XTboFkhkXPIrylrPWGnT4xaE51BJ4K1LY25oTZ47ndRLXm
	xRK424tC3QeMzerE+DshQ+aAdwsf70cqQxKo+BJ5YSZPraTaR75S28S+f4sy242VL7/XiQZkjO7
	VXgw8zMSGLjQ1ROrWMK2NJEKrsMZ/dXmCU+ryWLDo8tl6KK1txxxlMYQFx2EiJlo7Bv0utEW3SX
	va9HOGu+0PvwI15DMrORkmoIpUrysJKTiOeEs9eNel7+LIhec8eIjMHqDzQRXYeY9t5/OIFrwTw
	d0F7FF8XtDgAr7ZFRbf8Jvo+K9s6DHBngtp4JBUDStq4Zt6/eZqFWHqNJNXygviuIH18JU32tqe
	QlqFZTVzDu5j5VaizOO9el/uIyIykQhMidGfs7MnZMtTOaaq7V4r3ZuCZNHhdQ9gX9YJEBHKU48
	0bSKPakqo5mSzEookLam8mKPBNEiYbCzStdFvuE7+fV9YsDr4SxVKyz29vRJKroWC04GiDU9R+L
	pDzicoYVZJOPTp+brsOJygzznCtwR5h38OhbnaNsMX1uJKVtBaMjPJMUJpwF8e8/akI7AKyfGzY
	LS3T8LWFKjmbEOg7ogVUMolhBrYD7SXMsib6RgP3yAnhRoT2d6mNF+P7UGWp6UEAc6htSHds+cA
	WbYU0VrCmzpQHv4LDeYVU8=
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr17396897d50.125.1796194429497;
        Tue, 01 Dec 2026 22:53:49 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm17683780d50.10.2026.12.01.22.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:48 -0800 (PST)
Date: Tue, 01 Dec 2026 22:53:46 -0800
Message-ID: <77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
In-Reply-To: <cover.1796194107.git.chris@chrisdown.name>
References: <cover.1796194107.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
 numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_225350_816291_9A7B770B 
X-CRM114-Status: GOOD (  10.25  )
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

Check that command numbers outside the ioctl tables of /dev/liveupdate
and of a session fd fail with ENOTTY, not EINVAL.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../testing/selftests/liveupdate/liveupdate.c | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..8df62fda4710 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -530,4 +530,39 @@ TEST_F(liveupdate_device, preserve_many_files)
 	ASSERT_EQ(close(session_fd), 0);
 }
 
+/*
+ * Test Case: Unknown IOCTL Numbers
+ *
+ * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
+ * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
+ * known command with a bad argument.
+ */
+TEST_F(liveupdate_device, unknown_ioctl_number)
+{
+	char buf[64] = {};
+	int session_fd;
+
+	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
+	if (self->fd1 < 0 && errno == ENOENT)
+		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
+	ASSERT_GE(self->fd1, 0);
+
+	session_fd = luo_create_session(self->fd1, "unknown-ioctl-test");
+	ASSERT_GE(session_fd, 0);
+
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	ASSERT_EQ(close(session_fd), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1


