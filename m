Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51207606A685
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 10:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XNPYacPm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdIWFTbP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PAIup+rBV+79NrBsoQrtrAUxhHcJJPlCVIjFyWfOKjc=; b=XNPYacPmzX0zi1N3QkPPv+f9iS
	BOqjfFWUKLsP8bIvwXfQNr7UrEKDGzcRIclcOYEDrfpuv4aVMsbLOsYsj9QgR6HRdgHnJ174u5Aev
	6ykWfpWhfXplvMKCjPCL7ebj1JA53xhqhfgd6gz5RRxzyWcCjCjKGn0wtgOywQF87pwiUZX5cvWwN
	Dp515TBVOY7Hv+OPhmR7tXANyF5oOXmv69vZTgO2x6L6EFkqGh4YRDxnMJXO5NYUmzHdXUZwXjW8y
	JX2JLawlzndYtlJ9SBxERI7S/TfCUVmhRmB8aN8UVxjpKcK58mKYZbmwx6B44jty6XjszPOwvP6gd
	TLCe5cQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhqL-0000000BDmg-3im0;
	Wed, 02 Dec 2026 10:45:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhqJ-0000000BDmZ-17QC
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 10:45:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4F8E6275A;
	Wed,  2 Dec 2026 10:45:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650A21F00923;
	Wed,  2 Dec 2026 10:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208342;
	bh=PAIup+rBV+79NrBsoQrtrAUxhHcJJPlCVIjFyWfOKjc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bdIWFTbPMfTfy04vzXFN/O7ARqjzdc7NRhd88dShWJeFKbal7xodcbVAVqkFdL/Wx
	 5vDAKTKFtCZs7QAMoH2U+1M7YxGctD/TNW6QemYpl2rUpHjwKVbL8bKclMqF7tsFLD
	 86GQxq2EsrS5TXiLS6eVmGhhZ8o9WKvs8FmuZ8Inq8zZn1IvEKFtjlUll1RNnU885B
	 jLy/t98sfgb+oACxoSMmU9l0ocziIHpgEpWCzb28+7ZqOG3eLhWM3PVqKIQ1F6GYFe
	 iiOpjFZYStvEKU54IuCZAqdFi3R0/r8SfwApr5gF0u5PhcYAfT6plUb3Pr3bptBe/A
	 yQHAbM8r4AeQA==
From: Pratyush Yadav <pratyush@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,  Mike Rapoport
 <rppt@kernel.org>,  Pratyush Yadav <pratyush@kernel.org>,  Shuah Khan
 <shuah@kernel.org>,  Shuah Khan <skhan@linuxfoundation.org>,
  linux-kselftest@vger.kernel.org,  kexec@lists.infradead.org,
  linux-kernel@vger.kernel.org,  linux-api@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
 numbers
In-Reply-To: <77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
	(Chris Down's message of "Tue, 01 Dec 2026 22:53:46 -0800")
References: <cover.1796194107.git.chris@chrisdown.name>
	<77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
Date: Wed, 02 Dec 2026 10:45:38 +0000
Message-ID: <2vxzqzg0ufjh.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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

On Tue, Dec 01 2026, Chris Down wrote:

> Check that command numbers outside the ioctl tables of /dev/liveupdate
> and of a session fd fail with ENOTTY, not EINVAL.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  .../testing/selftests/liveupdate/liveupdate.c | 35 +++++++++++++++++++
>  1 file changed, 35 insertions(+)
>
> diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
> index 2dedd5fc2534..8df62fda4710 100644
> --- a/tools/testing/selftests/liveupdate/liveupdate.c
> +++ b/tools/testing/selftests/liveupdate/liveupdate.c
> @@ -530,4 +530,39 @@ TEST_F(liveupdate_device, preserve_many_files)
>  	ASSERT_EQ(close(session_fd), 0);
>  }
>  
> +/*
> + * Test Case: Unknown IOCTL Numbers
> + *
> + * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
> + * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
> + * known command with a bad argument.
> + */
> +TEST_F(liveupdate_device, unknown_ioctl_number)
> +{
> +	char buf[64] = {};
> +	int session_fd;
> +
> +	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
> +	if (self->fd1 < 0 && errno == ENOENT)
> +		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
> +	ASSERT_GE(self->fd1, 0);
> +
> +	session_fd = luo_create_session(self->fd1, "unknown-ioctl-test");
> +	ASSERT_GE(session_fd, 0);
> +
> +	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
> +	EXPECT_EQ(errno, ENOTTY);

Why 0x3f and 0xff? I assume you use this because
LIVEUPDATE_CMD_SESSION_BASE is 0x40, so you want to test for a command
before and after the base. This makes sense for a session FD, but for
/dev/liveupdate, LIVEUPDATE_CMD_BASE is 0x00, so both 0x3f and 0xff
would test for the same condition, right?

Also, please give these numbers a name. Otherwise we will forget why
these were used in the first place.

> +
> +	EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +
> +	ASSERT_EQ(close(session_fd), 0);
> +}
> +
>  TEST_HARNESS_MAIN

-- 
Regards,
Pratyush Yadav

