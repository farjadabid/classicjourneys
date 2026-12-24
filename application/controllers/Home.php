<?php if ( ! defined('BASEPATH')) exit('No direct script access allowed');

class Home extends MY_Controller {

	/**
	 * Default Controller
	 */
	
	public function __construct()
    {
    	// Call the Model constructor latest_product
        parent::__construct();
    }

    // Default Home Page
	public function index()
    {
        // global $config;
        $data['meta_dat']['title'] = 'Home | Could U Tell';
        $data['banner'] = $this->model_banner->find_by_pk(1);
        $data['cms_welcome'] = $this->model_cms_page->find_by_pk(1);
        $data['cms_image_slider'] = $this->model_cms_page->find_by_pk(2);

        $this->load_view("index", $data);
    }

   

    

    public function about(){
        $data['meta_dat']['title'] = 'About | Could U Tell';

        $data['banner'] = $this->model_banner->find_by_pk(2);
        $data['cms_about'] = $this->model_cms_page->find_by_pk(3);
        // debug($data['cms'],1);
        $this->load_view('about',$data);
    }
    public function contact_us(){
        $data['meta_dat']['title'] = 'Contact Us | Could U Tell';
        $data['banner'] = $this->model_banner->find_by_pk(5);
        $data['cms_contact'] = $this->model_cms_page->find_by_pk(5);
        $this->load_view('contact_us' , $data);
    } 

    public function faqs(){
        $data['meta_dat']['title'] = 'F.A.Qs | Could U Tell';
        $data['banner'] = $this->model_banner->find_by_pk(4);
        $data['cms_faq'] = $this->model_cms_page->find_by_pk(4);
        $data['faq'] = $this->model_faq->find_all_active();
        // debug($data['faq'],1);
        $this->load_view('faqs',$data);
    }

    public function virtualevent(){
        $data['meta_dat']['title'] = 'Virtual Event | Could U Tell';
        $data['banner'] = $this->model_banner->find_by_pk(3);
        $data['events'] = $this->model_events->find_all_active();
        $this->load_view('virtualevent',$data);
    }

    public function privacy_policy(){
        $data['meta_dat']['title'] = 'Policies | Could U Tell';
        $data['banner'] = $this->model_banner->find_by_pk(7);
        $data['cms_policies'] = $this->model_cms_page->find_by_pk(6);
        $this->load_view('privacy_policy',$data);
    }

    // public function inquirySubmit(){
    
    
    //     $formData = $_POST;
    //     // debug($_POST,1);
    //     $inserted_id = $this->model_inquiry->insert_record($formData);
    
    //     if($inserted_id){
    
    //         $param['status'] = 1;
    //         $param['txt'] = "Form Submitted Sucessfully";
    
    //     }else {
    //         $param['status'] = 0;
    //         $param['txt'] = "Form Not Submitted";
    
    //     }
        
    //     echo json_encode($param);
    
    // }

    public function inquirySubmit()
{
    $formData = $_POST;

    // Validate the email before saving or sending anything
    $email = filter_var(trim($formData['inquiry_email'] ?? ''), FILTER_VALIDATE_EMAIL);

    if (!$email) {
        echo json_encode(['status' => 0, 'txt' => 'Please enter a valid email address']);
        return;
    }

    $formData['inquiry_email'] = $email;
    $inserted_id = $this->model_inquiry->insert_record($formData);

    // debug($formData['inquiry_email'],1);

    if ($inserted_id) {
        $this->sendInquiryEmails($formData);

        $param['status'] = 1;
        $param['txt'] = "Form Submitted Successfully";
    } else {
        $param['status'] = 0;
        $param['txt'] = "Form Not Submitted";
    }

    echo json_encode($param);
}

    public function sendInquiryEmails(array $data)
    {
        $adminEmail = getenv('SMTP_USERNAME') ?: 'classicjourneys.pk@gmail.com';

        // 1. Notify the admin, listing all submitted fields
        $rows = '';
        foreach ($data as $field => $value) {
            $value = is_array($value) ? implode(', ', $value) : $value;
            $rows .= '<p><strong>' . htmlspecialchars(ucfirst($field)) . ':</strong> '
                   . nl2br(htmlspecialchars($value)) . '</p>';
        }

        $adminSent = $this->sendMail(
            $adminEmail,
            'New Inquiry Submitted',
            '<h3>A new inquiry has been submitted</h3>' . $rows,
            $data['inquiry_email'] // admin can click Reply to answer the user
        );

        // // 2. Confirm to the user
        $name = htmlspecialchars(substr($data['inquiry_fullname'] ?? 'there', 0, 50));

        $confirmationSent = $this->sendMail(
            $data['inquiry_email'],
            'We have received your inquiry',
            "<p>Hi {$name},</p>
             <p>Thank you for contacting us. We have received your inquiry and will get back to you soon.</p>",
            $adminEmail
        );

        return $adminSent && $confirmationSent;
    }

    private function sendMail($to, $subject, $body, $replyTo = null)
    {
        $smtpConfigPath = dirname(FCPATH) . DIRECTORY_SEPARATOR . 'smtp_config.php';
        $smtpSettings = array();

        if (is_file($smtpConfigPath)) {
            $loadedSettings = include $smtpConfigPath;
            if (!is_array($loadedSettings)) {
                log_message('error', 'Inquiry email not sent: smtp_config.php must return an array.');
                return false;
            }
            $smtpSettings = $loadedSettings;
        }

        $username = getenv('SMTP_USERNAME') ?: ($smtpSettings['username'] ?? '');
        $password = getenv('SMTP_PASSWORD') ?: ($smtpSettings['password'] ?? '');

        if (!$username || !$password) {
            log_message('error', 'Inquiry email not sent: SMTP credentials are not configured.');
            return false;
        }

        $this->load->library('email');

        $config = array(
            'protocol'    => 'smtp',
            'smtp_host'   => getenv('SMTP_HOST') ?: ($smtpSettings['host'] ?? 'smtp.gmail.com'),
            'smtp_port'   => (int) (getenv('SMTP_PORT') ?: ($smtpSettings['port'] ?? 587)),
            'smtp_crypto' => getenv('SMTP_CRYPTO') ?: ($smtpSettings['crypto'] ?? 'tls'),
            'smtp_user'   => $username,
            'smtp_pass'   => $password,
            'mailtype'    => 'html',
            'charset'     => 'UTF-8',
            'newline'     => "\r\n",
            'crlf'        => "\r\n"
        );

        $this->email->initialize($config);
        $this->email->clear(TRUE);
        $this->email->from($username, 'Classic Journeys');
        $this->email->to($to);

        if ($replyTo) {
            $this->email->reply_to($replyTo);
        }

        $this->email->subject($subject);
        $this->email->message($body);

        if ($this->email->send()) {
            return true;
        }

        log_message('error', 'Mail failed: ' . $subject . ' to ' . $to . '. ' . $this->email->print_debugger(array('headers')));
        return false;
    }
    
    public function sitemap()
    {  
        // debug($_SERVER,1);
        // echo "asd";die;
        // debug($data['brands'],1);
        $param001['fields'] = 'COUNT(*)';
        $count = $this->model_product->find_all_active($param001);
        $limit = 1000;
        $tot_product_count = $count[0]['COUNT(*)'];
        $pages = floor($tot_product_count / $limit);
        // debug($pages,1);
        if($_SERVER['REDIRECT_QUERY_STRING'] == '/sitemap.xml')
        {
            $data['count'] = $pages;
            $this->load_view('sitemap',$data);
        }
        else if($_SERVER['REDIRECT_QUERY_STRING'] == '/base_sitemap.xml')
        {
            $data['general'] = array('brands','about-us','contact-us','international-orders','terms-and-conditions','privacy-policy','return-policy','rma-policy','shipping-policy','warranty-information'); 
            $data['category'] = 'sitemapcategory.xml';
            $data['product'] = 'sitemapproduct.xml';
            $this->load_view('base_sitemap',$data);
        }else if($_SERVER['REDIRECT_QUERY_STRING'] == '/sitemapcategory.xml')
        {
            $param['fields'] = 'category_slug';
            $data['category'] = $this->model_category->find_all_active($param);
            $this->load_view('sitemap-category',$data);
        }else if(strpos($_SERVER['REDIRECT_QUERY_STRING'],'sitemapproduct') !== false)
        {
            $to = strpos($_SERVER['REDIRECT_QUERY_STRING'],'.');
            $str = substr($_SERVER['REDIRECT_QUERY_STRING'], 15,($to-15));
            $param['fields'] = 'product_slug';
            $param['limit'] = $limit;
            $param['offset'] = $str * $limit;
            $data['product'] = $this->model_product->find_all_active($param);
            $this->load_view('sitemap-product',$data);
        }
        // $data['general'] = array('brands','checkout','about-us','contact-us','international-orders','terms-and-conditions','privacy-policy','return-policy','rma-policy','shipping-policy','track-your-order','warranty-information'); 
        // // debug($data['general'],1);
        // $param['fields'] = 'product_slug';
        // $param['limit'] = 10000;
        // $param['offset'] = 0;
        // $data['product'] = $this->model_product->find_all_active($param);
        
        // unset($param);
        // $data['category'] = $this->model_category->find_all_active($param);
        // $this->load_view('sitemap',$data);
    }
    public function search_item(){

        $search =  $this->input->post('search'); 
        if($search):
            $searchDb = trim($search);
            $find_clans = $this->db->query('SELECT `clans_title`,`clans_slug` FROM `fb_clans`
                                            WHERE `clans_title` LIKE "%'.$searchDb.'%"')->result_array();       
    
            if(!empty($find_clans)){              

                    $html_content = '<ul id="search-list">';             
                        foreach($find_clans as $key =>$val):                            
                    $html_content .= ' <li><a href="'.base_url().'courses/'.$val['clans_slug'].'" >'.$val['clans_title'].'</a></li>';                    
                        endforeach;
                    $html_content .= ' </ul>';
            } else {
    
                    $html_content = '<ul id="search-list">          
                                        <li>No results found for<span style="font-style: italic;"><b>"'.$searchDb.'"</b></span></li> 
                                        <li><a href="'.base_url().'courses" style="color: #00abec;font-weight: 300;font-size: 12px;text-align: center;"> <b>Goto Courses</a></li>                   
                                    </ul>';
                }
    
                    echo $html_content;
        endif;             
    }             

    public function save_order()
{


                if ($this->userid > 0) {           
                $signupID = 0;
                $form_name = 'order';
                $order_data = $_POST['order'];
                // debug($order_data,1);
                $userData = $this->model_signup->find_by_pk($this->userid);

               
                $param_clan['where']['clans_slug'] = $order_data['order_billing_clan_id'];
                $clan_detail = $this->model_clans->find_one($param_clan);
               
                $order_total_amount = $order_data['order_amount'] ;
                $order_data['order_user_id'] = $this->userid;      
                $order_data['order_tax'] = 0;              
                $order_data['order_amount'] =  $order_total_amount;                          
                $order_data['order_total'] = $order_total_amount;
                $order_data['order_payment_status'] = 0;
                $order_data['order_user_id'] =  $this->userid;
                $order_data['order_billing_clan_id'] = $clan_detail['clans_id']; 
                $order_data['order_firstname'] = $order_data['order_billing_firstname'];
                $order_data['order_lastname'] = $order_data['order_billing_lastname'];
                $order_data['order_email'] = $userData['signup_email'];
                $order_data['order_address1'] = $order_data['order_billing_address'];
                $order_data['order_country'] = $order_data ['order_billing_country'];
                $order_data['order_state'] = $order_data['order_billing_state'];
                $order_data['order_city'] = $order_data['order_billing_city'];
                $order_data['order_zip'] = $order_data['order_billing_zip'];
                $order_data['order_phone'] = $order_data['order_billing_phone'];                           

            
                
                $inserted_id = $this->model_order->insert_record($order_data);
                $order_number_param['order_number'] = 'CC-'.$inserted_id;
                $this->model_order->update_by_pk($inserted_id, $order_number_param);
               
                
                if ($inserted_id > 0) {
                    
                    
                    $param['status'] = 1;
                    $param['txt'] = 'Thank You For The Donation';
                 
                    $param['oid'] = $inserted_id;
                    $param['order_amount'] = $order_data['order_amount'];                 
                    echo json_encode($param);
                } else {
                    $param['status'] = 0;
                    $param['txt'] = 'Failed to donate. Please try later.';
                    echo json_encode($param);
                }

            } 
            else 
            {

                $param['status'] = 2;
                $param['txt'] = 'You Must Login First';
                echo json_encode($param);
        
            }

           


}

public function stripe_payment()
{
    // debug($_POST,1);
    $response = "";
    if (isset($_POST) && array_filled($_POST)) {
        $order_id = intval($this->input->post('oid'));
        try {
            require_once(APPPATH . 'libraries/stripe-sdk/init.php');//or you
            // \Stripe\Stripe::setApiKey(STRIPE_SECRET_KEY);
            \Stripe\Stripe::setApiKey(g('db.admin.stripe_secret_key'));

            $token = $this->input->post('stripeToken');

            $custom_amount = $_POST['amount'];         
            
            ////FETCH ORDER DETAILS FOR MERCHANT/////////
            $pa['where']['order_id'] = $order_id;
            $pa['fields'] = 'order_firstname,order_lastname,order_billing_email,order_id';
            $da = $this->model_order->find_one($pa);
            
            ////CHECK IF CUSTOMER EXISTS ELSE CREATE////
            $exist = \Stripe\Customer::all(array(
                'email' => $da['order_billing_email'],
            ));
            // debug($exist,1);
            if(isset($exist['data'][0]['id']))
                {
                    $test['id'] = $exist['data'][0]['id'];
                    $test12 = \Stripe\Customer::update(
                        $test['id'],
                        ['source' => $token]
                    );
                }
                else{
                    $test = \Stripe\Customer::create(array(
                            'name' => $da['order_firstname'].' '.$da['order_lastname'],
                            'email' => $da['order_billing_email'],
                            'source' => $token
                        ));
                }
                
            ////CHARGE THE EXISTING CUSTOMER//////    
            $charge = \Stripe\Charge::create(array(
                "amount" => $custom_amount * 100,
                "currency" => 'USD',
                // "card" => $token,
                "description" => 'CC-'.$da['order_id'],
                "statement_descriptor" => 'Clans Club',
                "customer" => $test['id'],
                "capture" => true,
            ));
            // debug($charge,1);
            // debug($this->total_amount,1);


            $charge = str_replace('Stripe\Charge JSON:', '', $charge);
            // debug($charge,1);

            $response = json_decode($charge, true);
            // debug($response,1);
            if ($response['status'] == 'succeeded' ){
                $order_payment_status = 1; // pending
                //$this->email_invoice($order_id); Will be send on success method
            } else {
                $title = "Error found please try again";
                $order_payment_status = 0;
                $msg_type = 'error';
            }

        } // Since it's a decline, \Stripe\Error\Card will be caught
        catch (\Stripe\Error\Card $e) {
            echo "Since it's a decline, \Stripe\Error\Card will be caught";
            $body = $e->getJsonBody();
            $err = $body['error'];
            $title = $err;
            $order_payment_status = 0;
            $msg_type = 'error';
        } // Invalid parameters were supplied to Stripe's API
        catch (\Stripe\Error\InvalidRequest $e) {
            echo "Invalid parameters were supplied to Stripe's API";
            $body = $e->getJsonBody();
            $err = $body['error'];
            $title = $err;
            $order_payment_status = 0;
            $msg_type = 'error';
        } // Authentication with Stripe's API failed
        catch (\Stripe\Error\Authentication $e) {
            echo "Authentication with Stripe's API failed";
            $body = $e->getJsonBody();
            $err = $body['error'];
            $title = $err;
            $order_payment_status = 0;
            $msg_type = 'error';
        } // Network communication with Stripe failed
        catch (\Stripe\Error\ApiConnection $e) {
            echo "Network communication with Stripe failed";
            $body = $e->getJsonBody();
            $err = $body['error'];
            $title = $err;
            $order_payment_status = 0;
            $msg_type = 'error';
        } // Display a very generic error to the user, and maybe send
        catch (\Stripe\Error\Base $e) {
            echo "Display a very generic error to the user, and maybe send";
            $body = $e->getJsonBody();
            $err = $body['error'];
            $title = $err;
            $order_payment_status = 0;
            $msg_type = 'error';
        } // Since it's a decline, \Stripe\Error\Card will be caught
        catch (\Stripe\Exception\CardException $e) {
            $body = $e->getJsonBody();
            $err = $body['error'];
            $title = $err;
            $order_payment_status = 7;
            $msg_type = 'error';
        }
        catch (Exception $e) {
            // echo "Something else happened, completely unrelated to Stripe";
            $body = $e->getJsonBody();
            $err = $body['error'];
            $title = $err;
            $msg_type = 'error';
        }

        // debug($body);
        // debug($response,1);
        if ($order_payment_status == 1) 
        {
            // $data11['is_success'] = 1;
            // $this->session->set_userdata($data11);
            $params = array();
            $params['order_payment_status'] = 1;
            $params['order_status'] = 1;
            $params['order_payment_comments'] = 'Completed';
            $params['order_merchant'] = 'Stripe';
            $params['order_response'] = serialize($response);
            // debug($update,1);
            $update = $this->model_order->update_by_pk($order_id, $params);

            
            
            $admin_params['admin_order_status'] = 1;
            $order_detail_c = $this->model_order->find_by_pk($order_id);

            
            $clans = $this->model_clans->find_by_pk($order_detail_c['order_billing_clan_id']);

            $insertparam['clans_sponsor_signup_id'] =  $order_detail_c['order_user_id'];
            $isinserted = $this->model_clans->update_by_pk($clans['clans_id'],$insertparam);

                  
            
          
            $this->cart->destroy();
            redirect(l('home/success?oid=' . $order_id), true);
            // if (ENVIRONMENT != 'development') {
            //     // debug($order_id,1);
            //     $getorderDetail = $this->model_order->find_by_pk($order_id);
            //     $this->invoice_email($getorderDetail);
            // }
        } 
        
        // // Pending, to be captured later
        elseif ($order_payment_status == 2) 
        {   
            $params = array();
            $params['order_payment_status'] = 2;
            $params['order_status'] = 0;
            $params['order_charge_id'] = $response['charge_id'];
            $params['order_payment_comments'] = 'Pending due to admin approval';
            $params['order_merchant'] = 'Stripe';
            $params['order_response'] = serialize($response);
            // debug($update,1);
            $update = $this->model_order->update_by_pk($order_id, $params);
            $admin_params['admin_order_status'] = 0;
            $order_detail_c = $this->model_order->find_by_pk($order_id);
            redirect(l('home/success?oid=' . $order_id), true);
        }
        
        // Card Error/Declined
        elseif ($order_payment_status == 7) 
        {   
            $params = array();
            $params['order_payment_status'] = 7;
            $params['order_status'] = 0;
            $code = $body['error']['code']=='card_declined' ? $body['error']['decline_code'] : $body['error']['code'];
            $params['order_payment_comments'] = $body['error']['message'].' Error: '.$code;
            $params['order_merchant'] = 'Stripe';
            $params['order_response'] = serialize($response);
            // debug($update,1);
            $update = $this->model_order->update_by_pk($order_id, $params);
            redirect(l('home/error?oid=' . $order_id."&error=".$body['error']['message']), true);
        }
            
        else 
        {
            // debug($order_id,1);
            $this->save_order_delete($order_id);
            redirect(l('home/error?oid=' . $order_id."&error=".$body['error']['message']), true);
        }
    }
}


public function save_order_delete($order_id = 0)
{
    $ajax_order_id = $this->input->post('order_id');
    $get_order_id = $this->input->get('oid');
    if(isset($ajax_order_id))
    {
        $order_id = $ajax_order_id;
    }
    elseif(isset($get_order_id))
    {
        $order_id = $get_order_id;
    }
    if($order_id!=0)
    {
        $this->model_order->delete_by_pk($order_id);
       
    }
    
}

public function success()
{

    

    $order_id = $_GET['oid'];
   
  
    // debug($order_id,1);

    if (ENVIRONMENT != 'development') {
     
        $getorderDetail = $this->model_order->find_by_pk($order_id);
      
    }

    $this->cart->destroy();

  
    // Custom
    $getorderDetail = $this->model_order->find_by_pk($order_id);

    if($getorderDetail['order_custom_field'] != '' && strpos($getorderDetail['order_custom_field'],':'))
    {
     //   debug($admin_order_data['admin_order_custom_field'],1);
        if(strpos($getorderDetail['order_custom_field'],','))
        {
            $tmp_arr1 = explode(",",$getorderDetail['order_custom_field']);
            foreach($tmp_arr1 as $key => $val)
            {
                $tmp_arr2[$key] = explode(":",$val);
                $tmp_arr2[$key]['label'] = $tmp_arr2[$key][0];
                $tmp_arr2[$key]['value'] = $tmp_arr2[$key][1];
                unset($tmp_arr2[$key][0]);
                unset($tmp_arr2[$key][1]);
                $fin_arr = $tmp_arr2;
            }
        }
        else{
            $tmp_arr1 = explode(":",$getorderDetail['order_custom_field']);
            $fin_arr[0]['label'] = $tmp_arr1[0];
            $fin_arr[0]['value'] = $tmp_arr1[1];
        }

        $getorderDetail['order_custom_field'] = $fin_arr;
      //  debug($fin_arr,1);
    }
    $data['order_number'] = $getorderDetail['order_number'];
    $data['order_amount'] = $getorderDetail['order_amount'];
    $data['order_total'] = $getorderDetail['order_total'];
    $data['order_tax'] = $getorderDetail['order_tax'];
    $data['order_merchantfee'] = $getorderDetail['order_merchantfee'];
    $data['order_shipping'] = $getorderDetail['order_shipment_price'];
    $data['order_coupon_discount'] = $getorderDetail['order_coupon_discount'];
    $data['order_custom_field'] = $getorderDetail['order_custom_field'];

   
    $data['meta_dat']['title'] = "ThankYou";

    $this->load_view("success" , $data);
}


    public function page_not_found()
    {
        $this->load_view('404');
    }
}

