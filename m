Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02EC2606A33B
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fmfMHjCf;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XfP+dei9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:Message-ID:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=; b=fmfMHjCf5MrSGzv5NQ8yRYmq/2
	ufgrUSxyX2+7fPUJzYrDHeIZO9KWk9z73zi86nc43ctU4kTaB8heFa14dt/Ez8rTwIsWHq8kinePN
	Kaj9IzYb/PpoArCq1alAU5bz9fnJV4mKZXcjiVxYQhQQGHbOBnrEZWjqF+EEzW4reC3BoT8YDkK38
	A9Df3dRKFeORmTKtivonJOm4HPy+eJyp1urZG4WACVMg5PmZlX4xFkLYE+JyKysUQNspjgkMZcw4r
	YE3fk4reNAMet6Oim3CvQ82o2gnn38lyPC1mEcn/i9o5D48cOw9T26z1ZVfdbQfymulINJ3ozTJAq
	azVh2+UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaobt-00000008GzP-3NRo;
	Tue, 08 Dec 2026 06:23:33 +0000
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaobr-00000008Gyf-2DCU
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:23:32 +0000
Received: by mail-yw1-x1132.google.com with SMTP id 00721157ae682-8b4cd576f2aso31259097b3.0
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 22:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711009; x=1797315809; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=;
        b=XfP+dei9UKhFNMs7dYSax+W2ajjn0IYqp4U+wM2qQoxD559n4O3PqZW0nJfRsaRkn/
         MY3uaUPs9xh88SQVDF4R943tvde6MjLftcnsByuruHdKTQzXQzXGfF0XiXggXIWRQ/+2
         Bc9Oh8Y3umnYvfHTyL+QLIFwExjhZLtpuM/Os=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711009; x=1797315809;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=;
        b=aorSCGOl9w1N5bA28cNmdLfJClL7nyTWotZiqnbxp7kcT47x/ipExRfo/BaRpG2uhM
         IJwXS42dKOXdmodLR5Clynt/uSmJsrAnmV5DwJrqPx2XI9AsKoszCF/RAt/eYXLcVIhm
         fSWqFIvGh8zd5O/4sAtUpO/WKJV4QiZwCUmw4E0ZK5FCPPwMY+FyBVTjxdzIWSF7m2J2
         Fu2pGsw548YsijE8SuLEtRtJCO6r52e84gB7MqNiGgYiztOHSEtnTLuxTjRh/ntDWioc
         yw4h3caI+hUnd+Q0p9B8xghSb5Jhyly3TDq8e8Qk8qcUHMaJ33CgqDLG7FPXjSzynKC1
         00Dw==
X-Forwarded-Encrypted: i=1; AL+hErH5LrP9S3DsjKfZ4iQUKZyTkO6h9uxeja3EDuMG81pfzt12ycvtZ6BD9wd5RqUsn215WwMAHg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEfy5//S4tozv7W2O+fx0xMnC3Amkf6pJttCX2FPzvBsa9fg3W0
	Lj1fS+E/nF52tPOuMZvJMM2lSJ7nv2gFn6ogAHICVl1yh4YdRYkxQI7mqnz6epgotl8=
X-Gm-Gg: AZFdTZfRzYZHVT66hnoB4Lgg/PcM3uAVR1RCc6fPbrsw1VrdQ6MKGxs8xqjyqeHZx39
	HAb3vIF1CLcBkEZVYavY71fzQZqSmRhix2hCMihwbOARYaXmPCF5BeMCI8Q39LfugrDMHjT/bij
	yFrUlTj0+RLr1PItgLzl4391NNtsMdBflE0MlbfrYG9I3Cowlt0zHOmeKxtoMsM3vboAKyzPSjb
	SWDjPgnyXey4Cgi5LeOBt2Bz9OEuwjfeVkB1uBcsGrWpNIlX3PMOFP9C54fEXO7ckYGG5VrWWrZ
	3ItdlRa5q298DX0udRPrwYx31AytNrHsIMKEGILKMkFoDrqkJVgn99UgtD9dNJ8b9dSC3iK3L7J
	OteEJijOfjqihl9LjR1yszuOpIphC6Ef1kzmKXttPZflCEreMrnV0LOxIGXrJr/cLx+hvq8Nmx8
	gkPex2ucgg5H/0FbJ/dfWZ3jPdvrx+YTt6frfy6Wg2pA5Yt4fdHUcv328WdoOKmfjYEmJHkk8UA
	FZ36R58EQLMI9sjXhOOJYzsDRpj7CKnoslBaXYckSAJUkEN+v3o1beIvwUXEeIduku5HgRxgJkj
	3e+8unE4qmcdQxtfWm4C+INDSAz/f9ueX4Vn9U2pNxUEK1mKSwQ0UNAZakrTwKbrYxD4O07XdDE
	YgSEHboxrfbrDB4VKodDrsEawPe58uUrPwuXwN3dg4p/ysEof4Yj1LFpmospth/n+q2KJEeUGgZ
	denY8NbujBwVTSatzdt7ITz0xHfnMUMiYCMQjt4HLgYnb1ZbGwiv6IfoYQgmel2R2NaE+8elTRH
	s9XIoq1k4blJqe6XJxg7Cg=
X-Received: by 2002:a05:690c:6182:b0:8b4:dba5:f101 with SMTP id 00721157ae682-8b660d9a90amr60488027b3.52.1796711009508;
        Mon, 07 Dec 2026 22:23:29 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868dacsm56369057b3.8.2026.12.07.22.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:28 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:26 -0800
Message-ID: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] liveupdate: Check the ioctl number before reading the
	user size
To: Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>,
    pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_222331_573095_6940FCE4 
X-CRM114-Status: UNSURE (   7.67  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

luo_ioctl() and luo_session_ioctl() read the size field from the
argument before they check that the command is one of theirs. So
another driver's command whose number falls inside their ioctl table
fails with EFAULT instead of ENOTTY when its argument is NULL, eg.
TCGETS on /dev/liveupdate.

Patch 1 checks the command before calling get_user(), as fwctl already
does. Patch 2 extends the unknown_ioctl_number selftest with these
cases.

Chris Down (2):
  liveupdate: Check the ioctl number before reading the user size
  selftests/liveupdate: Test ENOTTY for foreign ioctls with a NULL
    argument

 kernel/liveupdate/luo_core.c                    |  7 ++++---
 kernel/liveupdate/luo_session.c                 |  7 ++++---
 tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
 3 files changed, 24 insertions(+), 7 deletions(-)


base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
-- 
2.56.1


