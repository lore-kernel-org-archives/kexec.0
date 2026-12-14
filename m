Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAD260A261F
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 01:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ulPrG60t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIZ8StCL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IMpEIFaz8wTx25zbPlnMmYFHf8FYZzpbCdOYh/Zr/5s=; b=ulPrG60tMzq1a1
	FPMfU7doPlAIfsG9VtN0EgDR23dDN+qLft8+8nGIKeCQBQXA1Kbtoli1wg19/wjunXvJKletvmPki
	FCXR7kbffqYqeK89MWfjfZcDTi0ioW+nGupCPmsKFa4oR0JUVyQ9p64QhdizXOebia72YIgxOs45n
	SsY9a3L/haumblh4xDmKoVP/I7GV3OL47lus6UnSAa+NZJQTC5O/Xgm9UGX1FGFkiLf50LvUFINVF
	abiY9clRaWneTc2YgSTsciqGRXeY7AKGZBGlMVaMSG9tDz/ctjj7MM+/lP1Tm0WSSCZ2gLbhXAlgk
	wTZt0SBEfopAFPhZLAVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugS-00000005wCS-3mXk;
	Mon, 14 Dec 2026 01:16:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugQ-00000005w9E-09GM
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 01:16:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C65A744DD1;
	Mon, 14 Dec 2026 01:16:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102391F01564;
	Mon, 14 Dec 2026 01:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211013;
	bh=IMpEIFaz8wTx25zbPlnMmYFHf8FYZzpbCdOYh/Zr/5s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QIZ8StCLS1IhTsEwxmUZegKMfsNwY+e+3/6LUtweHe5B5O5OP6RloCfBG8/vJWjVU
	 jHLfPS6po5a5B371ZGNdJ9kVsMp+eIRIQSOQjgGGIR1Z8KY1uWD0me/oCxh9FuX8pK
	 RioeNKg9FsqWmJ6vyJ8k6H4OGLnnYIjpWum0Ege1f0tkiAMaPKUZc1iZ5U5/Jsc0LH
	 awyKLNQN/9pyBfbCKRtT7owPw5Bv8Hvt5mRdaV2cMhEmW3lRetYrvDDKHZd/x8kuB6
	 aOgSYnsiqp48c3QoL9QwxBlDnOHznR4Iczg6jUvG492MBeJf//Sz9Ji+eVmtCRlIeq
	 3BHmquc6jw5aw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 16/18] selftests/liveupdate: Test the targets of
 retrieved tmpfs files
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261123233924.3970932-17-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-17-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099446.2127881.7390833480337668275.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8757; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Apzxk6ljUCtTsg04jI0sbIBgPeDl1VqHCyshIhlQNpk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N3tAbTNTDBUDyPCLCV4mRj4YZqnSDjDOZj+
 05nzozPhWeJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdwAKCRC7dyhM23N6
 3to8EAC6BRpKF9Em9yZ11YW3UR/+jtg4P2LGBMDdmfVW8LzC583rZi6G5x4H9TEOhsErR4+t8AO
 oFzHZ5rM3fsgBd9ltl1IKRd9hJyMTmChQ/E6HxqYl0Ty9czPmOxlm8NEViOt9v+BF5D9oWcW/Vk
 bAaPdPqEES1sozaAALCvMVNlDp81CEhRY2/brgIQZzrliM2NJPQFwa9DTABlI/wVi+vT+xawlH7
 xZeA+7bYNVNy2dkles5NXbR1vth1ZfvgoX/cFCXfDlK0KmjY/KdOZVJ4EyZGP+uPy+zYoF3a0Kq
 HABPcXv+U6nsQ4K98AXkuzqBykvRr2BQozy5sNPuxujtLjmOseydGFBtguJqygbUMPRKCdCfJk1
 i+4QtKPZdqFYR2KHZmFghoNR5B7w+WU9qei0DhKkBCEyEI2o6EML+7nEExPhAso2a6q7yHNsq5l
 2ZSfhlb2yeryf71o9CSkutA6IatRQ5d0S5oRnMrsd1k0XjBhPsw9VXgVLVVxmfnRbpb9In4Tb13
 pqcXmo3p4LxW08zF94P59fOmV3ZPBCgsKQLkMmdhEZJOXEPb0JLl5Ot5IwoKKm5GPVRnk6UUysH
 fcrE3VH6N2F27+x6bDPZeceobS+NxUcR5vo0eGlDhlYN5Mh7ia1j4gES7WFhVfpxi7g7702v+8Q
 tSdMjonJpLM/qhg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add test cases to luo_tmpfs for the file that a tmpfs file is retrieved
> into. It must be opened for writing, but can be write-only, and it keeps
> its file status flags. It must be an empty regular file on a tmpfs
> mount, so files with data, a size or blocks past the end of the file are
> rejected, and so are memfds, pipes, directories and immutable files. All
> of these failures can be retried with another file.
> 
> Also check that an unprivileged process can retrieve into a file it
> created, which keeps its owner and mode, that a running binary can be
> preserved through a read-only fd, and that the retrieved binary can't be
> executed until the session is finished, since LUO keeps it open for
> writing until then. The exec test case runs a copy of the test binary.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  .../testing/selftests/liveupdate/luo_tmpfs.c  | 496 +++++++++++++++++-
>  1 file changed, 494 insertions(+), 2 deletions(-)
>
> diff --git a/tools/testing/selftests/liveupdate/luo_tmpfs.c b/tools/testing/selftests/liveupdate/luo_tmpfs.c
> index 47d4fd27d105..27ec750351da 100644
> --- a/tools/testing/selftests/liveupdate/luo_tmpfs.c
> +++ b/tools/testing/selftests/liveupdate/luo_tmpfs.c
> @@ -69,8 +69,13 @@
>  
>  #define SMALL_SIZE		8192
>  #define SPARSE_PAGES		8
> +#define NOBODY			65534
>  #define TEST_UMASK		022
>  
> +/* The exec case runs a copy of this test with EXEC_ARG, see exec_main(). */
> +#define EXEC_ARG		"--exec"
> +#define EXEC_STATUS		200
> +
>  /* TAINT_BAD_PAGE, TAINT_DIE and TAINT_WARN. */
>  #define BAD_TAINT		((1L << 5) | (1L << 7) | (1L << 9))
>  
> @@ -129,8 +134,12 @@ struct test_case {
>  	int (*preserve)(struct test_case *tc);
>  	/* Stage 2: Retrieve the files and check them. */
>  	int (*verify)(struct test_case *tc);
> +	/* Stage 2: Optional checks after the session is finished. */
> +	int (*after_finish)(struct test_case *tc);
>  	/* The tokens of the case are token to token + 0xff. */
>  	__u64 token;
> +	/* State kept from verify() for after_finish(). */
> +	int result;
>  };
>  
>  static unsigned long page_size;
> @@ -147,6 +156,11 @@ static int do_fcntl(int fd, int cmd, long arg)
>  #endif
>  }
>  
> +static int do_fallocate(int fd, int mode, off_t offset, off_t len)
> +{
> +	return syscall(__NR_fallocate, fd, mode, offset, len);
> +}
> +
>  static int do_mount(const char *source, const char *target, const char *type,
>  		    unsigned long flags, const char *data)
>  {
> @@ -448,6 +462,206 @@ static int preserve_memfd(struct test_case *tc, unsigned int flags,
>  	return ret;
>  }
>  
> +static int drop_privileges(void)
> +{
> +	CHECK_EQ(syscall(__NR_setgroups, 0, NULL), 0);
> +	CHECK_EQ(syscall(__NR_setresgid, NOBODY, NOBODY, NOBODY), 0);
> +	CHECK_EQ(syscall(__NR_setresuid, NOBODY, NOBODY, NOBODY), 0);
> +	return KSFT_PASS;
> +}
> +
> +/* Run @fn(@tc) in a child process, and return its result. */
> +static int run_child(int (*fn)(struct test_case *tc), struct test_case *tc)
> +{
> +	int status, ret;
> +	pid_t pid;
> +
> +	fflush(stdout);
> +	pid = fork();
> +	CHECK(pid >= 0);
> +	if (!pid) {
> +		ret = fn(tc);
> +		fflush(stdout);
> +		_exit(ret);
> +	}
> +
> +	CHECK_EQ(waitpid(pid, &status, 0), pid);
> +	CHECK(WIFEXITED(status));
> +	return WEXITSTATUS(status);
> +}
> +
> +/*
> + * A copy of this test that is executed with EXEC_ARG writes a 0 byte to stdout
> + * once it runs, and exits with EXEC_STATUS once stdin is closed.
> + */
> +static int exec_main(void)
> +{
> +	char c;
> +
> +	if (write(STDOUT_FILENO, "", 1) != 1)
> +		return 1;
> +
> +	while (read(STDIN_FILENO, &c, 1) > 0)
> +		continue;
> +
> +	return EXEC_STATUS;
> +}
> +
> +/* Copy the binary of this test to a new file at @path. */
> +static int copy_self(const char *path)
> +{
> +	static char buf[65536];
> +	int in_fd, out_fd;
> +	ssize_t len;
> +
> +	in_fd = open("/proc/self/exe", O_RDONLY);
> +	CHECK(in_fd >= 0);
> +	out_fd = open(path, O_CREAT | O_EXCL | O_WRONLY, 0755);
> +	CHECK(out_fd >= 0);
> +
> +	while ((len = read(in_fd, buf, sizeof(buf))) > 0)
> +		CHECK_EQ(write(out_fd, buf, len), len);
> +	CHECK_EQ(len, 0);
> +
> +	close(out_fd);
> +	close(in_fd);
> +	return KSFT_PASS;
> +}
> +
> +/* Return the number of pages of the binary of this test. */
> +static long self_pages(void)
> +{
> +	struct stat st;
> +
> +	if (stat("/proc/self/exe", &st))
> +		return -1;
> +
> +	return nr_pages(st.st_size);
> +}
> +
> +/* Check that @fd has the contents of the binary of this test. */
> +static int check_self(int fd)
> +{
> +	long long size = file_size(fd);
> +	void *p, *self;
> +	int self_fd;
> +
> +	self_fd = open("/proc/self/exe", O_RDONLY);
> +	CHECK(self_fd >= 0);
> +	CHECK(size > 0);
> +	CHECK_EQ(file_size(self_fd), size);
> +
> +	p = mmap(NULL, size, PROT_READ, MAP_SHARED, fd, 0);
> +	CHECK(p != MAP_FAILED);
> +	self = mmap(NULL, size, PROT_READ, MAP_SHARED, self_fd, 0);
> +	CHECK(self != MAP_FAILED);
> +	CHECK(!memcmp(p, self, size));
> +
> +	munmap(self, size);
> +	munmap(p, size);
> +	close(self_fd);
> +	return KSFT_PASS;
> +}
> +
> +/*
> + * Execute the copy of this test at @path and wait until it runs. Return the
> + * write end of its stdin, which ends it when closed, or -errno if it can't be
> + * executed.
> + */
> +static int start_exe(const char *path, pid_t *pid)
> +{
> +	char *const argv[] = { (char *)path, EXEC_ARG, NULL };
> +	char *const envp[] = { NULL };
> +	unsigned char err = EIO;
> +	int in[2], out[2], status, ret;
> +
> +	if (pipe2(in, O_CLOEXEC))
> +		return -errno;
> +	if (pipe2(out, O_CLOEXEC)) {
> +		ret = -errno;
> +		close(in[0]);
> +		close(in[1]);
> +		return ret;
> +	}
> +
> +	fflush(stdout);
> +	*pid = fork();
> +	if (!*pid) {
> +		if (dup2(in[0], STDIN_FILENO) >= 0 &&
> +		    dup2(out[1], STDOUT_FILENO) >= 0)
> +			execve(path, argv, envp);
> +
> +		/* Report the error instead of the 0 byte from exec_main(). */
> +		err = errno;
> +		if (write(out[1], &err, 1) != 1)
> +			_exit(2);
> +		_exit(1);
> +	}

else pid < 0 err = errno ?

> +
> +	close(in[0]);
> +	close(out[1]);
> +	if (*pid > 0 && read(out[0], &err, 1) != 1)
> +		err = EIO;
> +	close(out[0]);
> +	if (!err)
> +		return in[1];
> +
> +	close(in[1]);
> +	if (*pid > 0)
> +		waitpid(*pid, &status, 0);
> +	return -err;
> +}
> +
> +/* End a program started by start_exe() and check its exit status. */
> +static int stop_exe(pid_t pid, int stdin_fd)
> +{
> +	int status;
> +
> +	close(stdin_fd);
> +	CHECK_EQ(waitpid(pid, &status, 0), pid);
> +	CHECK(WIFEXITED(status));
> +	CHECK_EQ(WEXITSTATUS(status), EXEC_STATUS);
> +	return KSFT_PASS;
> +}
> +
> +/* Execute the copy of this test at @path. Return 0 or -errno. */
> +static int run_exe(const char *path)
> +{
> +	pid_t pid = -1;
> +	int stdin_fd;
> +
> +	stdin_fd = start_exe(path, &pid);
> +	if (stdin_fd < 0)
> +		return stdin_fd;
> +
> +	return stop_exe(pid, stdin_fd) == KSFT_PASS ? 0 : -ECHILD;
> +}
> +
> +/*
> + * Preserve a copy of the binary of this test while it runs, through a
> + * read-only fd, since it can't be opened for writing.
> + */
> +static int preserve_running_exe(struct test_case *tc)
> +{
> +	int fd, stdin_fd;
> +	char path[128];

nit: MAX_PATH

> +	pid_t pid;
> +
> +	snprintf(path, sizeof(path), "src/%s", tc->name);
> +	TRY(copy_self(path));
> +
> +	stdin_fd = start_exe(path, &pid);
> +	CHECK(stdin_fd >= 0);
> +	CHECK_ERRNO(open(path, O_RDWR), ETXTBSY);
> +
> +	fd = open(path, O_RDONLY);
> +	CHECK(fd >= 0);
> +	CHECK_EQ(luo_session_preserve_fd(session_fd, fd, tc->token), 0);
> +	close(fd);
> +
> +	return stop_exe(pid, stdin_fd);
> +}
> +
>  /* Retrieve the file of @tc into a new file on a new mount at dst. */
>  static int restore_verify(struct test_case *tc)
>  {
> @@ -624,6 +838,229 @@ static int linked_target_verify(struct test_case *tc)
>  	return KSFT_PASS;
>  }
>  
> +/* Set the inode flag @flag, e.g. FS_IMMUTABLE_FL, on the file at @path. */
> +static int set_inode_flag(const char *path, int flag)
> +{
> +	int fd, flags, ret = 0;
> +
> +	fd = open(path, O_RDONLY);
> +	if (fd < 0)
> +		return -errno;
> +
> +	if (ioctl(fd, FS_IOC_GETFLAGS, &flags)) {
> +		ret = -errno;
> +	} else {
> +		flags |= flag;
> +		if (ioctl(fd, FS_IOC_SETFLAGS, &flags))
> +			ret = -errno;
> +	}
> +
> +	close(fd);
> +	return ret;
> +}
> +
> +static int target_rdonly_verify(struct test_case *tc)
> +{
> +	int target, rd_fd;
> +
> +	CHECK_EQ(mount_tmpfs("dst", 16, NULL), 0);

Nit:
#define DEFAULT_MOUNT_PAGES 16

-- 
Pasha


